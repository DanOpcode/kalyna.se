defmodule Kalyna.PortfolioComponents.About do
  @moduledoc "About section with the primary portrait."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

  attr(:lang, :string, required: true)

  def about(assigns) do
    ~H"""
    <section id="about" class="print-profile px-6 py-16">
      <div class="max-w-4xl mx-auto">
        <div class="grid md:grid-cols-3 gap-12 items-center">
          <div class="md:col-span-1 text-center">
            <img
              src={value(:portrait_one_src)}
              fetchpriority="high"
              srcset={value(:portrait_one_srcset)}
              sizes={value(:portrait_one_sizes)}
              width="192"
              height="192"
              alt={copy(@lang, :portrait_alt)}
              class="w-48 h-48 rounded-full mx-auto object-cover shadow-lg"
            />
          </div>
          <div class="md:col-span-2">
            <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-8 text-center md:text-left">
              {copy(@lang, :about_heading)}
            </h2>
            <div class="text-slate-600 dark:text-slate-200 space-y-6">
              <p>
                {copy(@lang, :about_background)}
              </p>
              <p>
                {copy(@lang, :about_approach)}
              </p>
            </div>
          </div>
        </div>
      </div>
    </section>
    """
  end
end
