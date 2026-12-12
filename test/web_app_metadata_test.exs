defmodule Kalyna.WebAppMetadataTest do
  use ExUnit.Case, async: true

  @docs Path.expand("../docs", __DIR__)

  for page <- ["index.html", "en/index.html", "404.html"] do
    test "#{page} publishes theme colors and favicon links in its head" do
      html = File.read!(Path.join(@docs, unquote(page)))
      assert [_, head] = Regex.run(~r/<head>(.*?)<\/head>/s, html)

      assert head =~
               ~s|name="theme-color" media="(prefers-color-scheme: light)" content="#f8fafc"|

      assert head =~
               ~s|name="theme-color" media="(prefers-color-scheme: dark)" content="#0f172a"|

      assert head =~
               ~s|rel="icon" type="image/x-icon" sizes="16x16 32x32 48x48" href="/favicon.ico"|

      assert head =~
               ~s|rel="apple-touch-icon" sizes="180x180" href="/images/apple-touch-icon.png"|

      assert File.regular?(Path.join(@docs, "images/apple-touch-icon.png"))

      if unquote(page) != "404.html" do
        assert head =~ ~s|rel="manifest" href="/site.webmanifest"|
      end
    end
  end

  test "the published manifest defines the install entry point and uses existing PNG icons" do
    manifest = @docs |> Path.join("site.webmanifest") |> File.read!() |> JSON.decode!()

    assert %{
             "name" => "Kalyna Solutions AB",
             "short_name" => "Kalyna",
             "start_url" => "/",
             "display" => "standalone",
             "background_color" => "#f8fafc",
             "theme_color" => "#f8fafc",
             "icons" => icons
           } = manifest

    assert icons == [
             %{
               "src" => "/images/favicon-192x192.png",
               "sizes" => "192x192",
               "type" => "image/png"
             },
             %{
               "src" => "/images/favicon-512x512.png",
               "sizes" => "512x512",
               "type" => "image/png"
             }
           ]

    for %{"src" => "/" <> path, "sizes" => sizes} <- icons do
      png = File.read!(Path.join(@docs, path))
      assert <<137, "PNG\r\n\x1A\n", 13::32, "IHDR", width::32, height::32, _::binary>> = png
      assert "#{width}x#{height}" == sizes
    end
  end

  test "the published ICO contains 16, 32, and 48 pixel icons" do
    ico = File.read!(Path.join(@docs, "favicon.ico"))
    assert <<0::16, 1::little-16, 3::little-16, directory::binary-size(48), _::binary>> = ico

    assert for(<<width, height, _::binary-size(14) <- directory>>, do: {width, height}) ==
             [{16, 16}, {32, 32}, {48, 48}]
  end
end
