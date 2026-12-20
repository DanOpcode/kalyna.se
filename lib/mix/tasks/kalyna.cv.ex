defmodule Mix.Tasks.Kalyna.Cv do
  use Mix.Task

  @shortdoc "Regenerate the Swedish and English CV PDFs"
  @requirements ["app.start"]

  @impl Mix.Task
  def run(args) do
    {opts, []} = OptionParser.parse!(args, strict: [chrome: :string])
    {:ok, config} = Tableau.Config.get()
    chrome = opts[:chrome] || System.get_env("CHROME_BIN")
    browser = if chrome, do: [chrome_executable: chrome], else: []

    {:ok, _} = Application.ensure_all_started(:chromic_pdf)
    {:ok, renderer} = ChromicPDF.start_link(browser)

    try do
      for lang <- ["sv", "en"] do
        relative = String.trim_leading(Kalyna.PortfolioCV.path(lang), "/")
        output = Path.join(config.include_dir, relative)
        File.mkdir_p!(Path.dirname(output))
        html = Kalyna.PortfolioCV.render(lang, config.url)

        :ok =
          ChromicPDF.print_to_pdf({:html, html},
            output: output,
            print_to_pdf: %{
              "printBackground" => true,
              "preferCSSPageSize" => true,
              "generateTaggedPDF" => true
            }
          )

        Mix.shell().info("Wrote #{output}")
      end
    after
      Supervisor.stop(renderer)
    end
  end
end
