defmodule Mix.Tasks.Kalyna.Images do
  use Mix.Task

  @shortdoc "Generate optimized images in the site output directory"

  @impl Mix.Task
  def run(_args) do
    output = Application.fetch_env!(:tableau, :config) |> Keyword.fetch!(:out_dir)

    {_, status} =
      System.cmd("python3", ["scripts/optimize-images.py", output],
        into: IO.stream(:stdio, :line),
        stderr_to_stdout: true
      )

    if status != 0, do: Mix.raise("Image generation failed with exit status #{status}")
  end
end
