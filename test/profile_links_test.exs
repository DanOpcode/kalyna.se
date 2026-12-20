defmodule Kalyna.ProfileLinksTest do
  use ExUnit.Case, async: true

  @github_url "https://github.com/DanOpcode"

  @profiles [
    {:x_url, "https://x.com/DanOpcode", :x_label,
     %{"sv" => "Följ mig på X", "en" => "Follow me on X"}}
  ]

  for lang <- ["sv", "en"], source <- [:template, :published] do
    test "#{lang} #{source} links X in the current tab with clear labels" do
      lang = unquote(lang)
      html = render(unquote(source), lang)

      refute html =~ ~r/<a\b[^>]*\bhref="#{Regex.escape(@github_url)}"/

      for {url_key, url, label_key, labels} <- @profiles do
        assert Kalyna.PortfolioContent.value(url_key) == url
        label = Map.fetch!(labels, lang)
        assert Kalyna.Translations.t(lang, label_key) == label

        pattern =
          ~r/<a\b([^>]*\bhref="#{Regex.escape(url)}"[^>]*)>(.*?)<\/a>/s

        anchors = Regex.scan(pattern, html)
        assert length(anchors) == 1
        [_, attributes, text] = hd(anchors)
        refute attributes =~ ~r/\btarget=/
        refute attributes =~ ~r/\brel="noopener/
        assert text |> String.replace(~r/<[^>]*>/, "") |> String.trim() == label
      end
    end
  end

  test "visible X link matches Person sameAs and GitHub remains in sameAs only" do
    for path <- ["/", "/en/"] do
      html = File.read!(Path.expand("../docs#{path}index.html", __DIR__))
      [_, json] = Regex.run(~r/<script type="application\/ld\+json">(.*?)<\/script>/s, html)
      graph = JSON.decode!(json)["@graph"]
      person = Enum.find(graph, &(&1["@type"] == "Person"))

      assert @github_url in person["sameAs"]
      refute html =~ ~r/<a\b[^>]*\bhref="#{Regex.escape(@github_url)}"/

      for {_, url, _, _} <- @profiles do
        assert url in person["sameAs"]
        assert html =~ ~s(href="#{url}")
      end
    end
  end

  for {directory, lang} <- [{"", "sv"}, {"en/", "en"}] do
    test "#{directory} Markdown includes the X profile link and omits GitHub" do
      directory = unquote(directory)
      lang = unquote(lang)
      markdown = File.read!(Path.expand("../docs/#{directory}index.md", __DIR__))

      refute markdown =~ @github_url

      for {_, url, label_key, _} <- @profiles do
        label = Kalyna.Translations.t(lang, label_key)
        assert markdown =~ "[#{label}](<#{url}>)"
      end
    end
  end

  defp render(:template, lang) do
    %{page: %{lang: lang}}
    |> Kalyna.HomePage.template()
    |> Phoenix.HTML.Safe.to_iodata()
    |> IO.iodata_to_binary()
  end

  defp render(:published, lang) do
    relative = if lang == "en", do: "en/index.html", else: "index.html"
    File.read!(Path.expand("../docs/#{relative}", __DIR__))
  end
end
