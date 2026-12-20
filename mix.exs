defmodule Kalyna.MixProject do
  use Mix.Project

  def project do
    [
      app: :kalyna,
      version: "0.1.0",
      elixir: "~> 1.20",
      start_permanent: Mix.env() == :prod,
      compilers: Mix.compilers(),
      aliases: aliases(),
      deps: deps()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:tableau, "~> 0.31.0"},
      {:tailwind, "~> 0.5.1", runtime: Mix.env() == :dev},
      {:phoenix_live_view, "~> 1.2.12"},
      {:tableau_dev_server, "~> 0.1.0", only: :dev},
      {:chromic_pdf, "~> 1.17", runtime: false}
    ]
  end

  defp aliases do
    [
      "tableau.server": ["kalyna.cv", "kalyna.images", "tableau.server"],
      build: [
        "kalyna.cv",
        "kalyna.security_txt",
        "kalyna.images",
        "tailwind default --minify",
        "kalyna.inline_css"
      ]
    ]
  end
end
