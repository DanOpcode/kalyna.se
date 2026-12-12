defmodule Kalyna.CrawlerMetadataTest do
  use ExUnit.Case, async: true

  test "published robots file advertises the production sitemap" do
    source = File.read!(Path.expand("../extra/robots.txt", __DIR__))
    published = File.read!(Path.expand("../docs/robots.txt", __DIR__))
    assert source == published
    assert published =~ "User-agent: *\nAllow: /"
    assert published =~ "Sitemap: https://www.kalyna.se/sitemap.xml"
  end

  test "each portfolio URL publishes the configured modification date" do
    sitemap = File.read!(Path.expand("../docs/sitemap.xml", __DIR__))
    entries = Regex.scan(~r/<url><loc>([^<]+)<\/loc><lastmod>([^<]+)<\/lastmod><\/url>/, sitemap)
    assert length(entries) == length(Regex.scan(~r/<url>/, sitemap))

    date = Application.fetch_env!(:tableau, Kalyna.SitemapExtension)[:portfolio_lastmod]

    assert Enum.sort(for [_, url, lastmod] <- entries, do: {url, Date.from_iso8601(lastmod)}) == [
             {"https://www.kalyna.se/", {:ok, date}},
             {"https://www.kalyna.se/en/", {:ok, date}}
           ]
  end

  test "the empty placeholder RSS feed is not published" do
    refute File.exists?(Path.expand("../docs/feed.xml", __DIR__))
  end
end
