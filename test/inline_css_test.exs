defmodule Kalyna.InlineCssTest do
  use ExUnit.Case, async: false

  @moduletag :tmp_dir
  @link ~s(<link rel="stylesheet" href="/css/site.css">)
  @css "body{color:red}"

  setup %{tmp_dir: output} do
    config = Application.fetch_env!(:tableau, :config)
    Application.put_env(:tableau, :config, Keyword.put(config, :out_dir, output))
    on_exit(fn -> Application.put_env(:tableau, :config, config) end)

    css_path = Path.join(output, "css/site.css")
    File.mkdir_p!(Path.dirname(css_path))
    File.write!(css_path, @css)

    %{html_path: Path.join(output, "index.html"), css_path: css_path}
  end

  test "inlines exactly one style block", %{html_path: path} do
    File.write!(path, "<head>#{@link}</head>")

    Mix.Tasks.Kalyna.InlineCss.run([])

    assert File.read!(path) == "<head><style>#{@css}</style></head>"
  end

  for count <- [0, 2] do
    test "raises with the path when an HTML file has #{count} stylesheet links", %{
      html_path: path
    } do
      count = unquote(count)
      html = "<head>#{String.duplicate(@link, count)}</head>"
      File.write!(path, html)

      assert_raise Mix.Error,
                   "Expected exactly one stylesheet link in #{path}, found #{count}",
                   fn ->
                     Mix.Tasks.Kalyna.InlineCss.run([])
                   end

      assert File.read!(path) == html
    end
  end

  test "rejects a whitespace-only stylesheet", %{html_path: path, css_path: css_path} do
    File.write!(path, @link)
    File.write!(css_path, " \n")

    assert_raise Mix.Error, "Cannot inline an empty stylesheet", fn ->
      Mix.Tasks.Kalyna.InlineCss.run([])
    end
  end
end
