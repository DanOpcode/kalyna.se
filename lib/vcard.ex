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
      "TITLE:Software developer and technical team lead",
      "PHOTO;VALUE=uri:" <>
        URI.to_string(URI.merge(site_url, PortfolioContent.value(:portrait_one_src))),
      "TEL;TYPE=WORK,VOICE:" <>
        String.replace_prefix(PortfolioContent.value(:phone_url), "tel:", ""),
      "EMAIL;TYPE=INTERNET,WORK:" <> PortfolioContent.value(:email_address),
      "URL:" <> site_url,
      "URL:" <> PortfolioContent.value(:linkedin_url),
      "NOTE:Signal: " <>
        PortfolioContent.value(:signal_username) <>
        "\\nTelegram: " <> PortfolioContent.value(:telegram_username),
      "END:VCARD",
      ""
    ]
    |> Enum.join("\r\n")
  end
end
