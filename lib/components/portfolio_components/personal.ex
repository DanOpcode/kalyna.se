defmodule Kalyna.PortfolioComponents.Personal do
  @moduledoc "Personal section with the secondary portrait."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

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
end
