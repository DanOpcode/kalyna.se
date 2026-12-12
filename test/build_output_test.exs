defmodule Kalyna.PerformanceTest do
  use ExUnit.Case, async: true

  for relative <- ["index.html", "en/index.html"] do
    test "#{relative} embeds current production CSS and prioritizes the LCP portrait" do
      html = File.read!(Path.expand("../docs/#{unquote(relative)}", __DIR__))
      assert [_, css] = Regex.run(~r/<style>(.*?)<\/style>/s, html)
      assert css =~ "@layer"
      assert css =~ "tailwindcss"
      refute File.exists?(Path.expand("../docs/css/site.css", __DIR__))
      refute html =~ ~s(rel="stylesheet")
      assert html =~ ~r/src="\/images\/profile1-[0-9a-f]{16}\.webp"[^>]*fetchpriority="high"/
    end
  end

  test "published image references match content fingerprints and cover every asset" do
    docs = Path.expand("../docs", __DIR__)
    source_dir = Path.expand("../extra", __DIR__)

    references =
      for page <- Path.wildcard(Path.join(docs, "**/*.{html,md}")),
          [url] <- Regex.scan(~r|/images/[\w./-]+\.[a-z]+(?![\w./-])|, File.read!(page)),
          into: MapSet.new(),
          do: url

    expected =
      for source <- Path.wildcard(Path.join(source_dir, "images/**/*")),
          File.regular?(source),
          into: MapSet.new() do
        original = Path.relative_to(source, source_dir)
        extension = Path.extname(original)
        bytes = File.read!(source)
        digest = :crypto.hash(:sha256, bytes) |> Base.encode16(case: :lower)
        published = Path.rootname(original) <> "-" <> String.slice(digest, 0, 16) <> extension
        assert File.read!(Path.join(docs, published)) == bytes
        "/" <> published
      end

    published =
      for path <- Path.wildcard(Path.join(docs, "images/**/*")),
          File.regular?(path),
          into: MapSet.new(),
          do: "/" <> Path.relative_to(path, docs)

    assert references == expected
    assert published == expected
  end

  test "company logos use original SVGs or WebP raster fallbacks" do
    raster_names = ~w(altero aqc avarn bitaddict idagree labgruppen)

    for relative <- ["index.html", "en/index.html"] do
      html = File.read!(Path.expand("../docs/#{relative}", __DIR__))
      sources = Regex.scan(~r/src="(\/images\/company_logo_([^".]+)-[0-9a-f]{16}\.[^"]+)"/, html)
      assert length(sources) == 14

      for [_, source, name] <- sources do
        extension = if name in raster_names, do: ".webp", else: ".svg"
        assert String.ends_with?(source, extension)
        assert File.exists?(Path.expand("../docs#{source}", __DIR__))
      end
    end

    for name <- raster_names do
      refute File.exists?(Path.expand("../docs/images/company_logo_#{name}.svg", __DIR__))
    end
  end
end
