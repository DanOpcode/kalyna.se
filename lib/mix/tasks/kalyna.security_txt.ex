defmodule Mix.Tasks.Kalyna.SecurityTxt do
  use Mix.Task

  @shortdoc "Write security.txt with an expiry based on the UTC build date"
  @path ".well-known/security.txt"
  @validity_days 180

  @impl Mix.Task
  def run(_args) do
    {:ok, config} = Tableau.Config.get()
    template = File.read!(Path.join(config.include_dir, @path))
    File.write!(Path.join(config.out_dir, @path), with_expiry(template, Date.utc_today()))
  end

  def with_expiry(template, build_date) do
    expiry_date = Date.add(build_date, @validity_days)
    expiry = DateTime.new!(expiry_date, ~T[00:00:00], "Etc/UTC")
    template <> "Expires: " <> DateTime.to_iso8601(expiry) <> "\n"
  end
end
