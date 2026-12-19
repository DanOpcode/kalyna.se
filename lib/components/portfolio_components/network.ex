defmodule Kalyna.PortfolioComponents.Network do
  @moduledoc "Kvadrat network section of the portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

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
end
