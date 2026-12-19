defmodule Kalyna.PortfolioComponents.Testimonial do
  @moduledoc "Testimonial section of the portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2]

  attr(:lang, :string, required: true)

  def testimonial(assigns) do
    ~H"""
    <section class="print-testimonial px-6 py-16">
      <div class="max-w-4xl mx-auto">
        <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-12 text-center">
          {copy(@lang, :testimonial_heading)}
        </h2>
        <div class="bg-white dark:bg-slate-800 rounded-xl shadow-lg p-8 md:p-12 relative">
          <!-- Quote Icon -->
          <div class="absolute top-6 left-6 text-blue-200 dark:text-blue-200">
            <svg
              aria-hidden="true"
              focusable="false"
              class="w-12 h-12"
              fill="currentColor"
              viewBox="0 0 24 24"
            >
              <path d="M14.017 21v-7.391c0-5.704 3.731-9.57 8.983-10.609l.995 2.151c-2.432.917-3.995 3.638-3.995 5.849h4v10h-10zm-14.017 0v-7.391c0-5.704 3.748-9.57 9-10.609l.996 2.151c-2.433.917-3.996 3.638-3.996 5.849h4v10h-10z" />
            </svg>
          </div>

          <div class="pt-8">
            <blockquote class="text-xl md:text-2xl text-slate-700 dark:text-slate-200 leading-relaxed mb-8 italic">
              {copy(@lang, :testimonial_quote)}
            </blockquote>
            <div class="font-semibold text-slate-900 dark:text-white text-lg">
              {copy(@lang, :testimonial_attribution)}
            </div>
          </div>
        </div>
      </div>
    </section>
    """
  end
end
