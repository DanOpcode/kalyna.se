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
             "TITLE:Software developer and technical team lead",
             "PHOTO;VALUE=uri:https://www.kalyna.se/images/profile1.webp",
             "TEL;TYPE=WORK,VOICE:+46707329868",
             "EMAIL;TYPE=INTERNET,WORK:daniel@kalyna.se",
             "URL:https://www.kalyna.se",
             "URL:https://linkedin.com/in/DanOpcode",
             "NOTE:Signal: DanOpcode.01\\nTelegram: @DanOpcode",
             "END:VCARD",
             ""
           ] == String.split(card, "\r\n")

    assert File.regular?("docs" <> PortfolioContent.value(:portrait_one_src))

    for page <- ["docs/index.html", "docs/en/index.html"] do
      assert File.read!(page) =~ ~r/href="#{Regex.escape(path)}"\s+download/
    end
  end
end
