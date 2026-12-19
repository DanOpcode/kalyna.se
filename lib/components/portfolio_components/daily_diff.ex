defmodule Kalyna.PortfolioComponents.DailyDiff do
  @moduledoc "Daily Diff project section of the portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

  attr(:lang, :string, required: true)

  def daily_diff(assigns) do
    ~H"""
    <section
      id="daily-diff"
      aria-labelledby="daily-diff-heading"
      class="px-6 py-16 sm:py-20 bg-[#160e26] text-white relative overflow-hidden"
    >
      <div
        aria-hidden="true"
        class="absolute inset-x-0 top-0 h-px bg-gradient-to-r from-transparent via-cyan-300 to-transparent"
      >
      </div>
      <div class="max-w-5xl mx-auto grid md:grid-cols-2 gap-10 lg:gap-14 items-center relative">
        <div>
          <h2 id="daily-diff-heading" class="text-3xl font-bold text-cyan-300 mb-5">
            {copy(@lang, :projects_heading)}
          </h2>
          <h3 id="daily-diff-title" class="text-2xl sm:text-3xl font-bold tracking-tight mb-5">
            {copy(@lang, :daily_diff_name)}
          </h3>
          <p class="text-2xl sm:text-3xl font-semibold leading-tight text-white mb-5">
            {copy(@lang, :daily_diff_tagline)}
          </p>
          <p class="text-slate-300 leading-relaxed mb-8">
            {copy(@lang, :daily_diff_description)}
          </p>
          <a
            href={value(:daily_diff_url)}
            class="inline-flex items-center justify-center gap-3 rounded-lg bg-cyan-300 text-slate-950 px-6 py-3 font-bold hover:bg-cyan-200 transition-colors focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-cyan-300"
          >
            {copy(@lang, :daily_diff_read_label)}
            <svg
              aria-hidden="true"
              focusable="false"
              class="w-5 h-5"
              viewBox="0 0 24 24"
              fill="none"
              stroke="currentColor"
              stroke-width="2"
            >
              <path d="M7 17 17 7M7 7h10v10" stroke-linecap="round" stroke-linejoin="round" />
            </svg>
          </a>
        </div>
        <a
          href={value(:daily_diff_url)}
          aria-label={copy(@lang, :daily_diff_visit_label)}
          class="block rounded-xl border border-fuchsia-400/30 overflow-hidden shadow-2xl shadow-fuchsia-500/15 md:-rotate-2 hover:rotate-0 transition-transform motion-reduce:transform-none motion-reduce:transition-none focus-visible:outline-2 focus-visible:outline-offset-4 focus-visible:outline-cyan-300"
        >
          <img
            src={value(:daily_diff_image_src)}
            srcset="/images/daily-diff.webp 480w, /images/daily-diff-768.webp 768w, /images/daily-diff-1200.webp 1200w"
            sizes="(min-width: 1024px) 484px, (min-width: 768px) calc((100vw - 88px) / 2), calc(100vw - 48px)"
            width="1200"
            height="630"
            loading="lazy"
            decoding="async"
            alt={copy(@lang, :daily_diff_image_alt)}
            class="w-full h-auto"
          />
        </a>
      </div>
    </section>
    """
  end
end
