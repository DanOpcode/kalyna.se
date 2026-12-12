defmodule Kalyna.PerformanceTest do
  use ExUnit.Case, async: true

  @docs Path.expand("../docs", __DIR__)
  @html_budget 170_000
  @html_gzip_budget 31_000
  @css_budget 40_000
  @css_gzip_budget 8_800
  @image_budget 935_000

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

  test "published HTML and inline CSS stay within their per-page budgets" do
    for path <- published_pages() do
      html = File.read!(path)

      css =
        Regex.scan(~r/<style\b[^>]*>(.*?)<\/style\s*>/is, html, capture: :all_but_first)
        |> IO.iodata_to_binary()

      page = Path.relative_to(path, @docs)
      assert_budget(page, byte_size(html), @html_budget)
      assert_budget("#{page} (gzip)", gzip_size(html), @html_gzip_budget)
      assert_budget("#{page} inline CSS", byte_size(css), @css_budget)
      assert_budget("#{page} inline CSS (gzip)", gzip_size(css), @css_gzip_budget)
    end
  end

  test "published images stay within their combined budget" do
    images = published_images()
    total = images |> Enum.map(&elem(&1, 1)) |> Enum.sum()

    largest =
      images
      |> Enum.sort_by(&elem(&1, 1), :desc)
      |> Enum.take(5)
      |> Enum.map_join("\n", &describe_image/1)

    assert total <= @image_budget,
           "docs/images/ totals #{total} bytes (budget #{@image_budget} bytes). " <>
             "Largest files:\n#{largest}"
  end

  test "every published image is referenced by generated HTML" do
    references =
      published_pages()
      |> Enum.flat_map(fn page ->
        ~r{/images/[^\s"'<>(),?#]+}
        |> Regex.scan(File.read!(page))
        |> List.flatten()
      end)
      |> MapSet.new()

    unused =
      published_images()
      |> Enum.reject(fn {path, _size} -> MapSet.member?(references, "/" <> path) end)
      |> Enum.map(&describe_image/1)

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

  defp published_pages, do: Path.wildcard(Path.join(@docs, "**/*.html"))

  defp published_images do
    @docs
    |> Path.join("images/**/*")
    |> Path.wildcard(match_dot: true)
    |> Enum.filter(&File.regular?/1)
    |> Enum.map(fn path -> {Path.relative_to(path, @docs), File.stat!(path).size} end)
  end

  defp describe_image({path, size}), do: "docs/#{path} (#{size} bytes)"

  defp gzip_size(""), do: 0
  defp gzip_size(content), do: content |> :zlib.gzip() |> byte_size()

  defp assert_budget(label, size, budget) do
    assert size <= budget, "docs/#{label} is #{size} bytes (budget #{budget} bytes)"
  end
end
