defmodule Mix.Tasks.Kalyna.FingerprintImages do
  use Mix.Task

  @shortdoc "Fingerprint published images and update their references"
  @image_url ~r{/images/[\w./-]+}

  @impl Mix.Task
  def run(_args) do
    {:ok, config} = Tableau.Config.get()
    output = config.out_dir

    urls =
      for source <- Path.wildcard(Path.join(config.include_dir, "images/**/*")),
          File.regular?(source),
          into: %{} do
        original = "/" <> Path.relative_to(source, config.include_dir)
        extension = Path.extname(original)
        bytes = File.read!(Path.join(output, original))
        digest = :crypto.hash(:sha256, bytes) |> Base.encode16(case: :lower)
        fingerprinted = Path.rootname(original) <> "-" <> binary_part(digest, 0, 16) <> extension
        File.write!(Path.join(output, fingerprinted), bytes)
        {original, fingerprinted}
      end

    for page <- Path.wildcard(Path.join(output, "**/*.{html,md}")) do
      contents = File.read!(page)

      updated =
        Regex.replace(@image_url, contents, fn url ->
          Map.get(urls, url, url)
        end)

      if updated != contents, do: File.write!(page, updated)
    end

    current = MapSet.new(Map.values(urls))

    for published <- Path.wildcard(Path.join(output, "images/**/*")),
        File.regular?(published),
        url = "/" <> Path.relative_to(published, output),
        Map.has_key?(urls, url) or
          (Regex.match?(~r/-[0-9a-f]{16}\.[^.\/]+$/, url) and not MapSet.member?(current, url)) do
      File.rm!(published)
    end
  end
end
