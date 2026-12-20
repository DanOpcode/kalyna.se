defmodule Kalyna.PortfolioComponents do
  @moduledoc "Shared, language-aware components for the Swedish and English portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2]
  import Kalyna.PortfolioComponents.About, only: [about: 1]
  import Kalyna.PortfolioComponents.AboutKalyna, only: [about_kalyna: 1]
  import Kalyna.PortfolioComponents.Architecture, only: [architecture: 1]
  import Kalyna.PortfolioComponents.Community, only: [community: 1]
  import Kalyna.PortfolioComponents.CompanyInformation, only: [company_information: 1]
  import Kalyna.PortfolioComponents.Contact, only: [contact: 1]
  import Kalyna.PortfolioComponents.DailyDiff, only: [daily_diff: 1]
  import Kalyna.PortfolioComponents.Expertise, only: [expertise: 1]
  import Kalyna.PortfolioComponents.Faq, only: [faq: 1]
  import Kalyna.PortfolioComponents.Hero, only: [hero: 1]
  import Kalyna.PortfolioComponents.Leadership, only: [leadership: 1]
  import Kalyna.PortfolioComponents.Network, only: [network: 1]
  import Kalyna.PortfolioComponents.Personal, only: [personal: 1]
  import Kalyna.PortfolioComponents.Testimonial, only: [testimonial: 1]
  import Kalyna.ExperienceComponents, only: [experience: 1]

  @external_resource Path.expand("../../assets/js/language-preference.js", __DIR__)
  @language_preference_script File.read!(@external_resource)

  attr(:lang, :string, required: true)

  def portfolio(assigns) do
    assigns = assign(assigns, :language_preference_script, @language_preference_script)

    ~H"""
    <div class="portfolio min-h-screen bg-gradient-to-br from-slate-50 to-slate-100 dark:from-slate-900 dark:to-slate-800">
      <div class="settings-row flex flex-wrap items-center justify-center gap-2 sm:gap-4 px-2 pt-6 text-xs sm:text-base">
        <nav
          id="language-navigation"
          aria-label="Language / Språk"
          class="min-h-12 flex flex-wrap items-center gap-2 sm:gap-4 px-2 sm:px-3 bg-white dark:bg-slate-800 text-slate-900 dark:text-white border border-slate-300 rounded-lg shadow-lg"
        >
          <a
            href="/"
            lang="sv"
            hreflang="sv"
            aria-current={if @lang == "sv", do: "page"}
            class="underline whitespace-nowrap"
          >
            <span aria-hidden="true">🇸🇪</span> Svenska
          </a>
          <a
            href="/en/"
            lang="en"
            hreflang="en"
            aria-current={if @lang == "en", do: "page"}
            class="underline whitespace-nowrap"
          >
            <span aria-hidden="true">🇬🇧</span> English
          </a>
        </nav>
        <!-- Theme preference -->
        <label class="min-h-12 bg-white dark:bg-slate-800 text-slate-900 dark:text-white border border-slate-300 rounded-lg px-2 sm:px-3 shadow-lg flex items-center gap-2">
          <span>{copy(@lang, :theme_label)}</span>
          <select
            id="theme-preference"
            aria-label={copy(@lang, :theme_label)}
            class="bg-white dark:bg-slate-800 rounded"
          >
            <option value="system">System</option>
            <option value="light">{copy(@lang, :light_label)}</option>
            <option value="dark">{copy(@lang, :dark_label)}</option>
          </select>
        </label>
      </div>

      <script>
        <%= Phoenix.HTML.raw(@language_preference_script) %>
      </script>

      <!-- Hero Section -->
      <.hero lang={@lang} />
      <.leadership lang={@lang} />

      <!-- About Section -->
      <.about lang={@lang} />

      <!-- Technologies Section -->
      <.expertise lang={@lang} />

      <.daily_diff lang={@lang} />

      <!-- Professional Experience Section -->
      <.experience lang={@lang} />
      <.architecture lang={@lang} />

      <!-- Testimonial Section -->
      <.testimonial lang={@lang} />

      <!-- Personal Section -->
      <.personal lang={@lang} />

      <.network lang={@lang} />

      <!-- Contact Section -->
      <.contact lang={@lang} />

      <!-- Content & Community Section -->
      <.community lang={@lang} />

      <!-- About Kalyna Section -->
      <.about_kalyna lang={@lang} />

      <!-- Company Information Section -->
      <.company_information lang={@lang} />

      <!-- FAQ Section -->
      <.faq lang={@lang} />

      <footer class="flex justify-center px-4 pb-8 pt-4">
        <img
          src="/images/logo-stylized.svg"
          alt=""
          width="111"
          height="112"
          loading="lazy"
          decoding="async"
          class="dark:invert"
        />
      </footer>
    </div>
    """
  end
end
