defmodule Mix.Tasks.Kalyna.SecurityTxt do
  use Mix.Task

  @shortdoc "Build the Tableau site and refresh security.txt when needed"
  @path ".well-known/security.txt"
  @renewal_days 30
  @validity_days 365

  @impl Mix.Task
  def run(_args) do
    {:ok, config} = Tableau.Config.get()
    published_path = Path.join(config.out_dir, @path)

    # Tableau copies the source template over the published file.
    previous =
      case File.read(published_path) do
        {:ok, content} -> content
        {:error, :enoent} -> ""
        {:error, reason} -> raise File.Error, action: "read", path: published_path, reason: reason
      end

    Mix.Task.run("tableau.build")
    template = File.read!(Path.join(config.include_dir, @path))
    File.write!(published_path, with_expiry(template, previous, Date.utc_today()))
  end

  def with_expiry(template, previous, build_date) do
    expiry_date = reusable_expiry(previous, build_date) || Date.add(build_date, @validity_days)
    expiry = DateTime.new!(expiry_date, ~T[00:00:00], "Etc/UTC")
    template <> "Expires: " <> DateTime.to_iso8601(expiry) <> "\n"
  end

  defp reusable_expiry(previous, build_date) do
    with [[value]] <- Regex.scan(~r/^Expires:[ \t]*(.*)$/mi, previous, capture: :all_but_first),
         <<date::binary-size(10), "T00:00:00Z">> <- String.trim(value),
         {:ok, expiry_date} <- Date.from_iso8601(date),
         days_remaining = Date.diff(expiry_date, build_date),
         true <- days_remaining > @renewal_days and days_remaining <= @validity_days do
      expiry_date
    else
      _ -> nil
    end
  end
end
