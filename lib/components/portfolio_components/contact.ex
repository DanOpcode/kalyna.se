defmodule Kalyna.PortfolioComponents.Contact do
  @moduledoc "Contact section with reusable contact cards and OpenPGP details."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]
  import Kalyna.PortfolioComponents.Card, only: [contact_card: 1]

  attr(:lang, :string, required: true)

  def contact(assigns) do
    ~H"""
    <section id="contact" class="px-6 py-16 bg-white dark:bg-slate-800">
      <div class="max-w-4xl mx-auto text-center">
        <h2 class="text-3xl font-bold text-slate-900 dark:text-white mb-8">
          {copy(@lang, :contact_heading)}
        </h2>
        <p class="text-xl text-slate-600 dark:text-slate-200 mb-8 max-w-2xl mx-auto">
          {copy(@lang, :contact_description)}
        </p>
        <p class="mb-8">
          <a
            href={value(:vcard_path)}
            download
            class="font-semibold text-blue-600 dark:text-blue-300"
          >
            {copy(@lang, :vcard_download)}
          </a>
        </p>
        <div class="grid sm:grid-cols-2 lg:grid-cols-6 lg:*:col-span-2 lg:[&>:nth-child(4)]:col-start-2 gap-6 max-w-4xl mx-auto">
          <!-- Email -->
          <.contact_card color={:blue} heading={copy(@lang, :email_heading)}>
            <:icon>
              <svg
                aria-hidden="true"
                focusable="false"
                class="w-6 h-6 text-blue-600"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M3 8l7.89 4.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"
                >
                </path>
              </svg>
            </:icon>
            <a
              href={value(:email_url)}
              class="text-blue-600 dark:text-blue-300 hover:text-blue-700 dark:hover:text-blue-400 transition-colors break-all"
            >
              {copy(@lang, :email_address)}
            </a>
            <details class="group mt-3 text-sm text-slate-700 dark:text-slate-200">
              <summary class="mx-auto flex w-fit cursor-pointer list-none items-center gap-1 rounded px-2 py-1 hover:underline">
                {copy(@lang, :gpg_heading)}
                <svg
                  aria-hidden="true"
                  class="size-3 group-open:rotate-180"
                  viewBox="0 0 16 16"
                  fill="none"
                  stroke="currentColor"
                >
                  <path d="m4 6 4 4 4-4" stroke-linecap="round" stroke-linejoin="round" />
                </svg>
              </summary>
              <p class="mt-2">
                {copy(@lang, :gpg_fingerprint_label)}
                <code class="block leading-relaxed">{value(:gpg_fingerprint)}</code>
              </p>
              <ul class="mt-2 flex flex-wrap justify-center gap-x-4 gap-y-2">
                <li :for={server <- [:openpgp, :ubuntu, :mailvelope]}>
                  <a
                    href={value(:"gpg_#{server}_url")}
                    class="text-blue-600 underline dark:text-blue-300"
                  >
                    {value(:"gpg_#{server}_label")}
                  </a>
                </li>
              </ul>
              <p class="mt-2">
                <a
                  href={value(:gpg_help_url)}
                  class="openpgp-help-link min-h-8 items-center gap-1 rounded px-2 text-blue-600 underline hover:bg-blue-100 focus-visible:outline-2 focus-visible:outline-offset-2 dark:text-blue-300 dark:hover:bg-slate-700"
                >
                  <svg
                    aria-hidden="true"
                    class="size-4"
                    viewBox="0 0 20 20"
                    fill="none"
                    stroke="currentColor"
                    stroke-width="1.5"
                  >
                    <circle cx="10" cy="10" r="8" />
                    <path d="M10 9v5m0-8v.25" stroke-linecap="round" />
                  </svg>
                  {copy(@lang, :gpg_help_label)}
                </a>
              </p>
            </details>
          </.contact_card>

          <!-- Phone -->
          <.contact_card color={:green} heading={copy(@lang, :phone_heading)}>
            <:icon>
              <svg
                aria-hidden="true"
                focusable="false"
                class="w-6 h-6 text-green-600"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  stroke-linecap="round"
                  stroke-linejoin="round"
                  stroke-width="2"
                  d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z"
                >
                </path>
              </svg>
            </:icon>
            <a
              href={value(:phone_url)}
              class="text-green-700 dark:text-green-300 hover:text-green-800 dark:hover:text-green-400 transition-colors"
            >
              {copy(@lang, :phone_number)}
            </a>
          </.contact_card>

          <!-- LinkedIn -->
          <.contact_card color={:blue} heading={copy(@lang, :linkedin_heading)}>
            <:icon>
              <svg
                aria-hidden="true"
                focusable="false"
                class="w-6 h-6 text-blue-600"
                fill="#0072b1"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433c-1.144 0-2.063-.926-2.063-2.065 0-1.138.92-2.063 2.063-2.063 1.14 0 2.064.925 2.064 2.063 0 1.139-.925 2.065-2.064 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z" />
              </svg>
            </:icon>
            <a
              href={value(:linkedin_url)}
              class="text-blue-600 dark:text-blue-300 hover:text-blue-700 dark:hover:text-blue-400 transition-colors"
            >
              {copy(@lang, :linkedin_label)}
            </a>
          </.contact_card>

          <.contact_card color={:blue} heading={copy(@lang, :signal_heading)}>
            <:icon>
              <svg
                aria-hidden="true"
                focusable="false"
                class="w-6 h-6 text-blue-600"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="1.7"
              >
                <path
                  d="M12 3a9 9 0 0 0-8.3 12.5L3 21l5.5-.7A9 9 0 1 0 12 3Z"
                  stroke-dasharray="2 2"
                  stroke-linecap="round"
                  stroke-linejoin="round"
                />
                <path d="M12 7a5 5 0 0 0-4.6 7L7 17l3-.4A5 5 0 1 0 12 7Z" stroke-linejoin="round" />
              </svg>
            </:icon>
            <p class="text-slate-700 dark:text-slate-200">{value(:signal_username)}</p>
          </.contact_card>

          <.contact_card color={:blue} heading={copy(@lang, :telegram_heading)}>
            <:icon>
              <svg
                aria-hidden="true"
                focusable="false"
                class="w-6 h-6 text-blue-600"
                viewBox="0 0 24 24"
                fill="none"
                stroke="currentColor"
                stroke-width="1.7"
                stroke-linecap="round"
                stroke-linejoin="round"
              >
                <path d="m3 10 18-7-4 18-6-5-3 3v-6l-5-3Zm5 3 13-10m-10 13 10-13" />
              </svg>
            </:icon>
            <a
              href={value(:telegram_url)}
              class="text-blue-600 dark:text-blue-300 hover:text-blue-700 dark:hover:text-blue-400 transition-colors"
            >{value(:telegram_username)}</a>
          </.contact_card>
        </div>
      </div>
    </section>
    """
  end
end
