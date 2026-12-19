defmodule Kalyna.PortfolioComponents do
  @moduledoc "Shared, language-aware components for the Swedish and English portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]
  import Kalyna.PortfolioComponents.About, only: [about: 1]
  import Kalyna.PortfolioComponents.Architecture, only: [architecture: 1]
  import Kalyna.PortfolioComponents.Community, only: [community: 1]
  import Kalyna.PortfolioComponents.Contact, only: [contact: 1]
  import Kalyna.PortfolioComponents.DailyDiff, only: [daily_diff: 1]
  import Kalyna.PortfolioComponents.Expertise, only: [expertise: 1]
  import Kalyna.PortfolioComponents.Hero, only: [hero: 1]
  import Kalyna.PortfolioComponents.Leadership, only: [leadership: 1]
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

  attr(:lang, :string, required: true)

  def personal(assigns) do
    ~H"""
    <section class="print-profile px-6 py-16">
      <div class="max-w-4xl mx-auto">
        <div class="grid md:grid-cols-3 gap-12 items-center">
          <div class="md:col-span-1 text-center">
            <img
              src={value(:portrait_two_src)}
              srcset="/images/profile2.webp 192w, /images/profile2-384.webp 384w, /images/profile2-576.webp 576w"
              sizes="192px"
              width="192"
              height="192"
              loading="lazy"
              decoding="async"
              alt={copy(@lang, :portrait_alt)}
              class="w-48 h-48 rounded-full mx-auto object-cover shadow-lg mb-6"
            />
          </div>
          <div class="md:col-span-2">
            <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-8 text-center md:text-left">
              {copy(@lang, :personal_heading)}
            </h2>
            <p class="mb-6 text-slate-600 dark:text-slate-200">
              {copy(@lang, :personal_background)}
            </p>
            <div class="grid md:grid-cols-2 gap-6 mt-8">
              <div>
                <h3 class="font-semibold text-slate-900 dark:text-white mb-3">
                  {copy(@lang, :interests_heading)}
                </h3>
                <ul class="space-y-2">
                  <li class="flex items-center text-slate-600 dark:text-slate-200">
                    <span class="w-2 h-2 bg-blue-600 rounded-full mr-3"></span>{copy(
                      @lang,
                      :finance_interest
                    )}
                  </li>
                  <li class="flex items-center text-slate-600 dark:text-slate-200">
                    <span class="w-2 h-2 bg-green-600 rounded-full mr-3"></span>{copy(
                      @lang,
                      :self_hosting_interest
                    )}
                  </li>
                  <li class="flex items-center text-slate-600 dark:text-slate-200">
                    <span class="w-2 h-2 bg-purple-600 rounded-full mr-3"></span>{copy(
                      @lang,
                      :elixir_interest
                    )}
                  </li>
                  <li class="flex items-center text-slate-600 dark:text-slate-200">
                    <span class="w-2 h-2 bg-orange-600 rounded-full mr-3"></span>{copy(
                      @lang,
                      :health_interest
                    )}
                  </li>
                </ul>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>
    """
  end

  attr(:lang, :string, required: true)

  def network(assigns) do
    ~H"""
    <section class="print-network px-6 py-16">
      <div class="max-w-4xl mx-auto rounded-lg p-10">
        <div class="grid md:grid-cols-3 gap-12 items-center">
          <div class="md:col-span-1 px-4 py-10 rounded-lg bg-[#d9d4fc] dark:bg-[#5e0228]">
            <img
              src={value(:kvadrat_logo_src)}
              width="838"
              height="158"
              loading="lazy"
              decoding="async"
              alt=""
              class="max-w-full max-h-full object-contain dark:brightness-0 dark:invert"
            />
          </div>
          <div class="md:col-span-2">
            <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-8 text-center md:text-left">
              {copy(@lang, :network_heading)}
            </h2>
            <p class="text-slate-600 dark:text-slate-200 mb-4">
              {copy(@lang, :network_description)}
            </p>
            <a
              href={value(:kvadrat_profile_url)}
              class="bg-white dark:bg-slate-700 border border-slate-300 dark:border-slate-600 text-slate-700 dark:text-slate-200 px-6 py-3 rounded-lg hover:bg-slate-50 dark:hover:bg-slate-800 transition-colors font-medium inline-block"
            >
              {copy(@lang, :kvadrat_profile_label)}
            </a>
          </div>
        </div>
      </div>
    </section>
    """
  end

  attr(:lang, :string, required: true)

  def about_kalyna(assigns) do
    ~H"""
    <section class="print-profile px-6 py-16 bg-white dark:bg-slate-800">
      <div class="max-w-4xl mx-auto">
        <div class="grid md:grid-cols-3 gap-12 items-center">
          <div class="md:col-span-1 text-center">
            <img
              src={value(:kalyna_image_src)}
              width="248"
              height="248"
              loading="lazy"
              decoding="async"
              alt={copy(@lang, :kalyna_image_alt)}
              class="w-48 h-48 lg:w-62 lg:h-62 rounded-full mx-auto object-cover shadow-lg border-4 border-white/20 dark:border-white/30"
            />
          </div>
          <div class="md:col-span-2">
            <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-8 text-center md:text-left">
              {copy(@lang, :kalyna_heading)}
            </h2>
            <p class="text-slate-600 dark:text-slate-200 leading-relaxed text-lg mb-4">
              <.ukrainian_text text={copy(@lang, :kalyna_intro)} />{" "}<a
                href={value(:plant_url)}
                title={copy(@lang, :plant_link_title)}
                class="text-blue-600 dark:text-blue-300 hover:text-blue-700 dark:hover:text-blue-400 transition-colors underline underline-offset-2"
              >{copy(@lang, :plant_link_label)}</a>{copy(@lang, :kalyna_symbolism)}<a
                href={value(:song_url)}
                title={copy(@lang, :song_link_title)}
                class="text-blue-600 dark:text-blue-300 hover:text-blue-700 dark:hover:text-blue-400 transition-colors underline underline-offset-2"
              >{copy(@lang, :song_link_label)}</a><.ukrainian_text text={copy(@lang, :song_history)} />{" "}<a
                href={value(:song_video_url)}
                title={copy(@lang, :song_video_title)}
                class="text-blue-600 dark:text-blue-300 hover:text-blue-700 dark:hover:text-blue-400 transition-colors underline underline-offset-2"
              >{copy(@lang, :song_video_label)}</a>{copy(@lang, :full_stop)}
            </p>
          </div>
        </div>
      </div>
    </section>
    """
  end

  attr(:lang, :string, required: true)

  def company_information(assigns) do
    ~H"""
    <section class="print-company px-6 py-16 bg-slate-100 dark:bg-slate-900">
      <div class="max-w-4xl mx-auto">
        <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-12 text-center">
          {copy(@lang, :company_heading)}
        </h2>
        <div class="max-w-2xl mx-auto">
          <div class="bg-white dark:bg-slate-800 p-8 rounded-lg shadow-lg">
            <dl class="space-y-4 text-slate-600 dark:text-slate-200 mb-8">
              <div class="flex justify-between">
                <dt class="font-medium">{copy(@lang, :legal_name_label)}</dt>
                <dd>{copy(@lang, :company_name)}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="font-medium">{copy(@lang, :registration_label)}</dt>
                <dd>
                  <a
                    href={value(:company_registration_url)}
                    class="text-blue-600 underline dark:text-blue-300"
                  >
                    {copy(@lang, :company_registration)}
                  </a>
                </dd>
              </div>
              <div class="flex justify-between">
                <dt class="font-medium">{copy(@lang, :vat_label)}</dt>
                <dd>{copy(@lang, :company_vat)}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="font-medium">{copy(@lang, :location_label)}</dt>
                <dd>{copy(@lang, :company_location)}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="font-medium">{copy(@lang, :registered_office_label)}</dt>
                <dd>{copy(@lang, :registered_office)}</dd>
              </div>
              <div class="flex justify-between">
                <dt class="font-medium">{copy(@lang, :tax_label)}</dt>
                <dd class="text-green-700 dark:text-green-400 font-medium">
                  {copy(@lang, :company_tax_status)}
                </dd>
              </div>
            </dl>

            <div class="pt-6 border-t border-slate-200 dark:border-slate-600">
              <h3 class="font-semibold text-slate-900 dark:text-white mb-4 text-center">
                {copy(@lang, :availability_heading)}
              </h3>
              <p class="text-center text-slate-600 dark:text-slate-200">
                {copy(@lang, :availability_description)}
              </p>
            </div>
          </div>
        </div>
      </div>
    </section>
    """
  end

  attr(:text, :string, required: true)

  defp ukrainian_text(assigns) do
    parts =
      Regex.split(~r/(Ой у лузі червона калина|Калина)/u, assigns.text, include_captures: true)
      |> Enum.map(fn text ->
        {text, if(Regex.match?(~r/[А-Яа-яІіЇїЄє]/u, text), do: "uk")}
      end)

    assigns = assign(assigns, :parts, parts)

    ~H"""
    <span :for={{text, lang} <- @parts} lang={lang}>{text}</span>
    """
  end
end
