defmodule Kalyna.PortfolioComponents.Card do
  @moduledoc "Reusable card shells for the portfolio contact and community sections."
  use Phoenix.Component

  @contact_icon_classes %{
    blue: "w-12 h-12 mx-auto mb-4 bg-blue-100 rounded-full flex items-center justify-center",
    green: "w-12 h-12 mx-auto mb-4 bg-green-100 rounded-full flex items-center justify-center"
  }

  @community_icon_classes %{
    blue: "w-16 h-16 mx-auto mb-4 bg-blue-100 rounded-lg flex items-center justify-center",
    red: "w-16 h-16 mx-auto mb-4 bg-red-100 rounded-lg flex items-center justify-center"
  }

  @community_link_classes %{
    blue:
      "bg-blue-600 text-white px-6 py-3 rounded-lg hover:bg-blue-700 transition-colors font-medium inline-block",
    red:
      "bg-red-600 text-white px-6 py-3 rounded-lg hover:bg-red-700 transition-colors font-medium inline-block"
  }

  attr(:icon_class, :string, required: true)
  attr(:heading_class, :string, required: true)
  attr(:heading, :string, required: true)
  slot(:icon, required: true)
  slot(:inner_block, required: true)

  def card(assigns) do
    ~H"""
    <div class="text-center bg-white dark:bg-slate-800 p-6 rounded-lg shadow-sm">
      <div class={@icon_class}>
        {render_slot(@icon)}
      </div>
      <h3 class={@heading_class}>
        {@heading}
      </h3>
      {render_slot(@inner_block)}
    </div>
    """
  end

  attr(:color, :atom, required: true)
  attr(:heading, :string, required: true)
  slot(:icon, required: true)
  slot(:inner_block, required: true)

  def contact_card(assigns) do
    assigns = assign(assigns, :icon_class, Map.fetch!(@contact_icon_classes, assigns.color))

    ~H"""
    <.card
      icon_class={@icon_class}
      heading_class="font-semibold text-slate-900 dark:text-white mb-2"
      heading={@heading}
    >
      <:icon>{render_slot(@icon)}</:icon>
      {render_slot(@inner_block)}
    </.card>
    """
  end

  attr(:color, :atom, required: true)
  attr(:heading, :string, required: true)
  attr(:description, :string, required: true)
  attr(:url, :string, required: true)
  attr(:label, :string, required: true)
  attr(:rel, :string, default: nil)
  slot(:icon, required: true)

  def community_card(assigns) do
    assigns =
      assigns
      |> assign(:icon_class, Map.fetch!(@community_icon_classes, assigns.color))
      |> assign(:link_class, Map.fetch!(@community_link_classes, assigns.color))

    ~H"""
    <.card
      icon_class={@icon_class}
      heading_class="text-xl font-bold text-slate-900 dark:text-white mb-3"
      heading={@heading}
    >
      <:icon>{render_slot(@icon)}</:icon>
      <p class="text-slate-600 dark:text-slate-200 mb-4">
        {@description}
      </p>
      <a href={@url} rel={@rel} class={@link_class}>
        {@label}
      </a>
    </.card>
    """
  end
end
