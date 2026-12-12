defmodule Kalyna.VCardTest do
  use ExUnit.Case, async: true

  alias Kalyna.PortfolioContent

  test "the published vCard matches the public contact details and both pages link it" do
    path = PortfolioContent.value(:vcard_path)
    card = File.read!("docs" <> path)
    assert card == Kalyna.VCard.render("https://www.kalyna.se")

    assert [
             "BEGIN:VCARD",
             "VERSION:3.0",
             "N:Jonsson;Daniel;;;",
             "FN:Daniel Jonsson",
             "ORG:Kalyna Solutions AB",
             "TEL;TYPE=WORK,VOICE:+46707329868",
             "EMAIL;TYPE=INTERNET,WORK:daniel@kalyna.se",
             "URL:https://www.kalyna.se",
             "END:VCARD",
             ""
           ] == String.split(card, "\r\n")

    for page <- ["docs/index.html", "docs/en/index.html"] do
      assert File.read!(page) =~ ~r/href="#{Regex.escape(path)}"\s+download/
    end
  end
end
