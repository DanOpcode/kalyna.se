defmodule Kalyna.PortfolioCVTest do
  use ExUnit.Case, async: true

  alias Kalyna.PortfolioCV

  for {lang, page} <- [{"sv", "index.html"}, {"en", "en/index.html"}] do
    test "#{lang} publishes and links its own CV PDF" do
      path = PortfolioCV.path(unquote(lang))
      pdf = File.read!("docs" <> path)
      assert pdf == File.read!("extra" <> path)
      assert <<"%PDF-", _::binary>> = pdf
      assert String.ends_with?(String.trim_trailing(pdf, "\n"), "%%EOF")
      assert File.read!("docs/" <> unquote(page)) =~ ~r/href="#{Regex.escape(path)}"\s+download/
    end

    test "#{lang} CV renders the shared contact details and work history" do
      lang = unquote(lang)
      html = PortfolioCV.render(lang, "https://www.kalyna.se")
      assert html =~ ~s(<html lang="#{lang}">)
      assert html =~ ~s(<a href="mailto:daniel@kalyna.se">)
      assert html =~ "break-inside: avoid"

      for company <- Kalyna.Experience.companies(lang) do
        assert html =~ Phoenix.HTML.safe_to_string(Phoenix.HTML.html_escape(company.name))
      end
    end
  end
end
