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
      assert html =~ ~r/src="\/images\/profile1.webp"[^>]*fetchpriority="high"/
    end
  end

  test "every published image is referenced by generated HTML" do
    docs = Path.expand("../docs", __DIR__)

    references =
      Path.wildcard(Path.join(docs, "**/*.html"))
      |> Enum.flat_map(fn page ->
        ~r{/images/[^\s"'<>(),?#]+}
        |> Regex.scan(File.read!(page))
        |> List.flatten()
      end)
      |> MapSet.new()

    unused =
      Path.wildcard(Path.join(docs, "images/**/*"))
      |> Enum.filter(&File.regular?/1)
      |> Enum.reject(&MapSet.member?(references, "/" <> Path.relative_to(&1, docs)))
      |> Enum.map(fn path ->
        "#{Path.relative_to(path, docs)} (#{File.stat!(path).size} bytes)"
      end)

    assert unused == [], "Unreferenced published images:\n#{Enum.join(unused, "\n")}"
  end

  test "company logos use original SVGs or WebP raster fallbacks" do
    raster_names = ~w(altero aqc avarn bitaddict idagree labgruppen)

    for relative <- ["index.html", "en/index.html"] do
      html = File.read!(Path.expand("../docs/#{relative}", __DIR__))
      sources = Regex.scan(~r/src="(\/images\/company_logo_([^".]+)\.[^"]+)"/, html)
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
