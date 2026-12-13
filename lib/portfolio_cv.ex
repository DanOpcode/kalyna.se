defmodule Kalyna.PortfolioCV do
  @moduledoc "Renders a print-ready CV from the localized portfolio content."

  use Phoenix.Component
  alias Kalyna.Experience
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

  @external_resource Path.expand("../assets/css/cv.css", __DIR__)
  @css File.read!(@external_resource)

  def path("sv"), do: "/daniel-jonsson-cv.pdf"
  def path("en"), do: "/en/daniel-jonsson-cv.pdf"

  def render(lang, base_url) do
    {recent, earlier} = lang |> Experience.companies() |> Enum.split(4)

    %{
      lang: lang,
      site: URI.merge(base_url, if(lang == "en", do: "/en/", else: "/")),
      css: @css,
      recent: recent,
      earlier: earlier
    }
    |> document()
    |> Phoenix.HTML.Safe.to_iodata()
    |> IO.iodata_to_binary()
  end

  defp document(assigns) do
    ~H"""
    <!doctype html>
    <html lang={@lang}>
      <head>
        <meta charset="utf-8" />
        <title>{value(:portrait_alt)} · CV</title>
        <style>
          <%= Phoenix.HTML.raw(@css) %>
        </style>
      </head>
      <body>
        <header class="masthead">
          <h1>{value(:portrait_alt)}</h1>
          <p>
            {copy(@lang, :lead_developer_role)} · {copy(@lang, :team_leader_role)} · {value(
              :devops_area
            )}
          </p>
          <address>
            <a href={value(:email_url)}>{value(:email_address)}</a>
            <a href={value(:phone_url)}>{value(:phone_number)}</a>
            <a href={@site}>kalyna.se</a>
          </address>
        </header>
        <main>
          <section>
            <h2>{copy(@lang, :about_heading)}</h2>
            <p>{copy(@lang, :about_background)}</p>
            <p>{copy(@lang, :about_approach)}</p>
          </section>
          <section>
            <h2>{copy(@lang, :experience_heading)}</h2>
            <article :for={company <- @recent}>
              <.company_heading company={company} lang={@lang} />
              <div :for={project <- company.projects}>
                <h4 :if={project.title}>{project.title}</h4>
                <p :if={project.assignment}>{project.assignment}</p>
                <p :if={project.benefit}>{project.benefit}</p>
              </div>
            </article>
            <article :for={company <- @earlier} class="earlier">
              <.company_heading company={company} lang={@lang} />
            </article>
          </section>
        </main>
      </body>
    </html>
    """
  end

  defp company_heading(assigns) do
    ~H"""
    <header class="company-heading">
      <div>
        <h3>
          <a :if={@company.url} href={@company.url}>{@company.name}</a>
          <span :if={!@company.url}>{@company.name}</span>
        </h3>
        <p>{@company.summary}</p>
      </div>
      <p class="dates">
        {@company.start_year}–{@company.end_year || copy(@lang, :experience_present)}
      </p>
    </header>
    """
  end
end
