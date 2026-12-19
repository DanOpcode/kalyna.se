defmodule Kalyna.PortfolioComponents.CompanyInformation do
  @moduledoc "Company information section of the portfolio."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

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
end
