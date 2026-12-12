defmodule Kalyna.SitemapExtension do
  @moduledoc "Publish a sitemap with dates from the portfolio and dated posts."
  use Tableau.Extension, key: :sitemap

  @impl true
  def post_write(%{site: %{config: config, pages: pages}} = token) do
    portfolio_lastmod =
      :tableau
      |> Application.fetch_env!(__MODULE__)
      |> Keyword.fetch!(:portfolio_lastmod)

    entries =
      for page <- Enum.uniq_by(pages, & &1.permalink) do
        location =
          config.url
          |> URI.merge(page.permalink)
          |> URI.to_string()
          |> Phoenix.HTML.html_escape()
          |> Phoenix.HTML.safe_to_string()

        lastmod = lastmod(page, portfolio_lastmod)
        "  <url><loc>#{location}</loc>#{lastmod}</url>\n"
      end

    File.write!(Path.join(config.out_dir, "sitemap.xml"), [
      ~s(<?xml version="1.0" encoding="UTF-8"?>\n),
      ~s(<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n),
      entries,
      "</urlset>\n"
    ])

    {:ok, token}
  end

  defp lastmod(%{permalink: path}, date) when path in ["/", "/en/"],
    do: "<lastmod>#{Date.to_iso8601(date)}</lastmod>"

  defp lastmod(%{date: %DateTime{} = date}, _portfolio_lastmod),
    do: "<lastmod>#{DateTime.to_iso8601(date)}</lastmod>"

  defp lastmod(_page, _portfolio_lastmod), do: ""
end
