defmodule Kalyna.PortfolioComponents.Faq do
  @moduledoc "Frequently asked questions section of the portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2]

  attr(:lang, :string, required: true)

  def faq(assigns) do
    ~H"""
    <section id="faq" aria-labelledby="faq-heading" class="px-6 py-16 bg-white dark:bg-slate-800">
      <div class="max-w-4xl mx-auto">
        <h2
          id="faq-heading"
          class="text-3xl font-bold text-slate-900 dark:text-white mb-12 text-center"
        >
          {copy(@lang, :faq_heading)}
        </h2>
        <div class="space-y-8">
          <div>
            <h3 class="text-xl font-semibold text-slate-900 dark:text-white mb-3">
              {copy(@lang, :faq_availability_question)}
            </h3>
            <p class="text-slate-600 dark:text-slate-200 leading-relaxed">
              {copy(@lang, :faq_availability_answer)}
            </p>
          </div>
          <div>
            <h3 class="text-xl font-semibold text-slate-900 dark:text-white mb-3">
              {copy(@lang, :faq_remote_question)}
            </h3>
            <p class="text-slate-600 dark:text-slate-200 leading-relaxed">
              {copy(@lang, :faq_remote_answer)}
            </p>
          </div>
          <div>
            <h3 class="text-xl font-semibold text-slate-900 dark:text-white mb-3">
              {copy(@lang, :faq_engagement_question)}
            </h3>
            <p class="text-slate-600 dark:text-slate-200 leading-relaxed">
              {copy(@lang, :faq_engagement_answer)}
            </p>
          </div>
          <div>
            <h3 class="text-xl font-semibold text-slate-900 dark:text-white mb-3">
              {copy(@lang, :faq_technology_question)}
            </h3>
            <p class="text-slate-600 dark:text-slate-200 leading-relaxed">
              {copy(@lang, :faq_technology_answer)}
            </p>
          </div>
          <div>
            <h3 class="text-xl font-semibold text-slate-900 dark:text-white mb-3">
              {copy(@lang, :faq_team_question)}
            </h3>
            <p class="text-slate-600 dark:text-slate-200 leading-relaxed">
              {copy(@lang, :faq_team_answer)}
            </p>
          </div>
          <div>
            <h3 class="text-xl font-semibold text-slate-900 dark:text-white mb-3">
              {copy(@lang, :faq_start_question)}
            </h3>
            <p class="text-slate-600 dark:text-slate-200 leading-relaxed">
              {copy(@lang, :faq_start_answer)}
            </p>
          </div>
        </div>
      </div>
    </section>
    """
  end
end
