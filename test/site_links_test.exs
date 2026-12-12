defmodule Kalyna.SiteLinksTest do
  use ExUnit.Case, async: true

  @origin "https://www.kalyna.se"

  for lang <- ["sv", "en"], source <- [:template, :published] do
    test "#{lang} #{source} links the hero site name to the canonical host" do
      lang = unquote(lang)
      html = render(unquote(source), lang)
      hero_href = if lang == "en", do: "#{@origin}/en/", else: "#{@origin}/"

      assert html =~ ~s(href="#{hero_href}">kalyna.se</a>)
    end
  end

  for relative <- ["index.html", "en/index.html"] do
    test "#{relative} contains no non-www site URLs" do
      html = File.read!(Path.expand("../docs/#{unquote(relative)}", __DIR__))

      # Match bare https://kalyna.se and subdirectory paths, but not the
      # news.kalyna.se subdomain or email addresses.
      refute html =~ ~r{https://kalyna\.se(?:/|["'?#])}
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
