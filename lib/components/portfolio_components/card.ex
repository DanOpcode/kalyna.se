defmodule Kalyna.PortfolioComponents.Card do
  @moduledoc "Reusable card shells for the portfolio contact and community sections."
  use Phoenix.Component

  @contact_icon_classes %{
    blue: "w-12 h-12 mx-auto mb-4 bg-blue-100 rounded-full flex items-center justify-center",
    green: "w-12 h-12 mx-auto mb-4 bg-green-100 rounded-full flex items-center justify-center"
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
end
