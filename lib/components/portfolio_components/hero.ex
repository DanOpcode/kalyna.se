defmodule Kalyna.PortfolioComponents.Hero do
  @moduledoc "Hero section of the portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

  attr(:lang, :string, required: true)

  def hero(assigns) do
    ~H"""
    <section class="portfolio-hero px-6 py-20 max-w-4xl mx-auto text-center">
      <div class="flex items-center justify-center mb-8">
        <img
          src={value(:logo_src)}
          decoding="async"
          srcset="/images/logo.webp 64w, /images/logo-128.webp 128w, /images/logo-192.webp 192w"
          sizes="64px"
          width="64"
          height="58"
          alt={copy(@lang, :logo_alt)}
          class="w-16 mr-4 shrink-0"
        />
        <div>
          <p class="print-masthead">{copy(@lang, :portrait_alt)}</p>
          <h1 class="text-3xl sm:text-5xl font-bold text-slate-900 dark:text-white">
            {copy(@lang, :company_name)}
          </h1>
        </div>
      </div>
      <p class="text-xl text-slate-600 dark:text-slate-200 mb-8 max-w-2xl mx-auto leading-relaxed">
        {copy(@lang, :tagline)}
      </p>
      <p class="print-masthead print-contact">
        <a href={value(:email_url)}>{copy(@lang, :email_address)}</a>
        <span>{copy(@lang, :phone_number)}</span>
        <a href={if @lang == "en", do: "https://www.kalyna.se/en/", else: "https://www.kalyna.se/"}>kalyna.se</a>
      </p>
      <div class="hero-actions flex flex-col sm:flex-row gap-4 justify-center">
        <a
          href={value(:contact_fragment)}
          class="bg-blue-600 hover:bg-blue-700 text-white px-8 py-3 rounded-lg transition-colors font-medium"
        >
          {copy(@lang, :contact_heading)}
        </a>
        <a
          href={Kalyna.PortfolioCV.path(@lang)}
          download
          class="border border-blue-600 text-blue-700 dark:border-blue-300 dark:text-blue-200 hover:bg-blue-50 dark:hover:bg-slate-800 px-8 py-3 rounded-lg transition-colors font-medium"
        >
          {copy(@lang, :cv_download)}
        </a>
      </div>
    </section>
    """
  end
end
