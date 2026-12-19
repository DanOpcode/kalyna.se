defmodule Kalyna.PortfolioComponents.Expertise do
  @moduledoc "Expertise section of the portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2]

  attr(:lang, :string, required: true)

  def expertise(assigns) do
    ~H"""
    <section id="expertise" class="px-6 py-16">
      <div class="max-w-4xl mx-auto">
        <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-8 text-center">
          {copy(@lang, :expertise_heading)}
        </h2>
        <div class="grid md:grid-cols-3 gap-8">
          <div class="text-center">
            <h3 class="text-xl font-semibold text-slate-900 dark:text-slate-100 mb-4">
              {copy(@lang, :roles_heading)}
            </h3>
            <ul class="text-slate-600 dark:text-slate-200 space-y-2">
              <li>{copy(@lang, :team_leader_role)}</li>
              <li>{copy(@lang, :lead_developer_role)}</li>
              <li>{copy(@lang, :developer_role)}</li>
            </ul>
          </div>
          <div class="text-center">
            <h3 class="text-xl font-semibold text-slate-900 dark:text-slate-100 mb-4">
              {copy(@lang, :areas_heading)}
            </h3>
            <ul class="text-slate-600 dark:text-slate-200 space-y-2">
              <li>{copy(@lang, :fullstack_area)}</li>
              <li>{copy(@lang, :backend_area)}</li>
              <li>{copy(@lang, :devops_area)}</li>
            </ul>
          </div>
          <div class="text-center">
            <h3 class="text-xl font-semibold text-slate-900 dark:text-slate-100 mb-4">
              {copy(@lang, :platforms_heading)}
            </h3>
            <ul class="text-slate-600 dark:text-slate-200 space-y-2">
              <li>{copy(@lang, :linux_platform)}</li>
              <li>{copy(@lang, :windows_platform)}</li>
              <li>{copy(@lang, :web_platform)}</li>
            </ul>
          </div>
        </div>
      </div>
    </section>
    """
  end
end
