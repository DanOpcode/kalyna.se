defmodule Kalyna.VCard do
  @moduledoc "Renders Daniel's public contact details as a vCard 3.0 file."

  alias Kalyna.PortfolioContent

  def render(site_url) do
    [
      "BEGIN:VCARD",
      "VERSION:3.0",
      "N:Jonsson;Daniel;;;",
      "FN:" <> PortfolioContent.value(:portrait_alt),
      "ORG:" <> PortfolioContent.value(:company_name),
      "TEL;TYPE=WORK,VOICE:" <>
        String.replace_prefix(PortfolioContent.value(:phone_url), "tel:", ""),
      "EMAIL;TYPE=INTERNET,WORK:" <> PortfolioContent.value(:email_address),
      "URL:" <> site_url,
      "END:VCARD",
      ""
    ]
    |> Enum.join("\r\n")
  end
end
