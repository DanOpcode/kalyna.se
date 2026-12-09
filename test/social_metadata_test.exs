defmodule Kalyna.SocialMetadataTest do
  use ExUnit.Case, async: true

  @origin "https://www.kalyna.se"

  for lang <- ["sv", "en"], source <- [:template, :published] do
    test "#{lang} #{source} has consistent sharing metadata" do
      lang = unquote(lang)
      path = if lang == "en", do: "/en/", else: "/"
      image = "#{@origin}/images/social-portrait-#{lang}.png"

      title =
        if lang == "en",
          do: "Daniel Jonsson – software developer in Stockholm",
          else: "Daniel Jonsson – systemutvecklare i Stockholm"

      html =
        case unquote(source) do
          :template ->
            render(%{lang: lang, permalink: path, title: title})

          :published ->
            File.read!(Path.expand("../docs#{path}index.html", __DIR__))
        end

      metadata = metadata(html)
      assert html =~ ~s(rel="canonical" href="#{@origin}#{path}")
      assert metadata["og:url"] == "#{@origin}#{path}"
      assert metadata["og:image"] == image
      assert metadata["twitter:image"] == image
      assert metadata["og:image:type"] == "image/png"
      assert metadata["og:image:width"] == "1200"
      assert metadata["og:image:height"] == "630"

      assert metadata["og:title"] ==
               "#{String.replace(title, "&", "&amp;")} | Kalyna Solutions AB"

      assert metadata["twitter:title"] == metadata["og:title"]
      assert metadata["twitter:description"] == metadata["og:description"]
      assert metadata["description"] == metadata["og:description"]
      assert metadata["robots"] == "max-image-preview:large"
      assert metadata["author"] == "Daniel Jonsson"
      assert metadata["referrer"] == "strict-origin-when-cross-origin"
      assert metadata["og:image:alt"] == metadata["twitter:image:alt"]
      assert metadata["twitter:card"] == "summary_large_image"
      assert metadata["twitter:creator"] == "@DanOpcode"
      assert metadata["og:locale"] == if(lang == "en", do: "en_GB", else: "sv_SE")
      assert metadata["og:locale:alternate"] == if(lang == "en", do: "sv_SE", else: "en_GB")

      if lang == "en" do
        assert metadata["og:description"] =~
                 if(unquote(source) == :template,
                   do: "Independent consultant",
                   else: "Daniel Jonsson"
                 )

        assert metadata["og:image:alt"] ==
                 "Kalyna Solutions AB offers full-stack development, DevOps and technical team leadership. Portrait of Daniel Jonsson against a backdrop of Västra Långängskärret on Lidingö."
      else
        assert metadata["og:description"] =~
                 if(unquote(source) == :template, do: "Egenkonsult", else: "Daniel Jonsson")

        assert metadata["og:image:alt"] ==
                 "Kalyna Solutions AB erbjuder fullstackutveckling, DevOps och teknisk teamledning. Porträtt av Daniel Jonsson mot en bakgrund av Västra Långängskärret på Lidingö."
      end

      refute html =~ "raw.githubusercontent.com"
      refute html =~ ~s(content="/apple-touch-icon.png")
    end
  end

  for directory <- ["extra", "docs"] do
    test "#{directory} 404 page remains noindex" do
      html = File.read!(Path.expand("../#{unquote(directory)}/404.html", __DIR__))
      assert metadata(html)["robots"] == "noindex"
    end
  end

  test "other pages keep their own canonical URL and metadata" do
    html =
      render(%{
        lang: "en",
        permalink: "/articles/example/",
        title: "Example",
        description: "A specific page."
      })

    metadata = metadata(html)
    assert metadata["og:url"] == "#{@origin}/articles/example/"
    assert metadata["og:title"] == "Example | Kalyna Solutions AB"
    assert metadata["twitter:title"] == metadata["og:title"]
    assert metadata["og:description"] == "A specific page."
    assert metadata["robots"] == "max-image-preview:large"
    assert metadata["og:image"] == "#{@origin}/images/social-portrait-en.png"
    refute html =~ "hreflang="
    refute metadata["og:locale:alternate"]
  end

  for lang <- ["sv", "en"] do
    test "the #{lang} deployed preview image matches its declared dimensions" do
      filename = "social-portrait-#{unquote(lang)}.png"
      deployed = File.read!(Path.expand("../docs/images/#{filename}", __DIR__))

      assert <<137, 80, 78, 71, 13, 10, 26, 10, 13::32, "IHDR", 1200::32, 630::32, _::binary>> =
               deployed
    end
  end

  defp render(page) do
    %{page: page, site: %{config: %{url: @origin}}, inner_content: []}
    |> Kalyna.RootLayout.template()
    |> IO.iodata_to_binary()
  end

  defp metadata(html) do
    Regex.scan(~r/<meta\s[^>]+>/, html)
    |> Map.new(fn [tag] ->
      attrs =
        Regex.scan(~r/([\w:]+)="([^"]*)"/, tag, capture: :all_but_first)
        |> Map.new(fn [name, value] -> {name, value} end)

      {attrs["property"] || attrs["name"], attrs["content"]}
    end)
  end
end
