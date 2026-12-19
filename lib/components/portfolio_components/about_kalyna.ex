defmodule Kalyna.PortfolioComponents.AboutKalyna do
  @moduledoc "About Kalyna section with the name etymology."
  use Phoenix.Component
  import Kalyna.PortfolioContent, only: [copy: 2, value: 1]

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
