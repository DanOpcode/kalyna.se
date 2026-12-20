defmodule Kalyna.FaqTest do
  use ExUnit.Case, async: true

  alias Kalyna.{PortfolioContent, Translations}

  @faq_keys [
    :faq_heading,
    :faq_availability_question,
    :faq_availability_answer,
    :faq_remote_question,
    :faq_remote_answer,
    :faq_engagement_question,
    :faq_engagement_answer,
    :faq_technology_question,
    :faq_technology_answer,
    :faq_team_question,
    :faq_team_answer,
    :faq_start_question,
    :faq_start_answer
  ]

  test "both languages provide non-empty FAQ copy" do
    for lang <- ["sv", "en"] do
      for key <- @faq_keys do
        assert Translations.t(lang, key) =~ ~r/\S/
      end

      entries = PortfolioContent.faq(lang)
      assert length(entries) in 5..8

      for %{question: question, answer: answer} <- entries do
        assert question =~ ~r/\S/
        assert answer =~ ~r/\S/
      end
    end
  end

  for lang <- ["sv", "en"], source <- [:template, :published] do
    test "#{lang} #{source} renders the FAQ questions and answers" do
      lang = unquote(lang)
      html = render(unquote(source), lang)

      assert html =~ ~s(id="faq")
      assert html =~ ~s(id="faq-heading")
      assert html =~ ~s(aria-labelledby="faq-heading")
      assert html =~ Translations.t(lang, :faq_heading)

      for %{question: question, answer: answer} <- PortfolioContent.faq(lang) do
        assert html =~ question
        assert html =~ answer
      end
    end
  end

  for {directory, lang} <- [{"", "sv"}, {"en/", "en"}] do
    test "#{directory} Markdown includes the FAQ" do
      directory = unquote(directory)
      lang = unquote(lang)
      markdown = File.read!(Path.expand("../docs/#{directory}index.md", __DIR__))

      assert markdown =~ "## #{Translations.t(lang, :faq_heading)}"

      for %{question: question, answer: answer} <- PortfolioContent.faq(lang) do
        assert markdown =~ "### #{question}"
        assert markdown =~ answer
      end
    end
  end

  for {path, lang} <- [{"/", "sv"}, {"/en/", "en"}] do
    test "#{path} FAQPage structured data matches the visible FAQ" do
      path = unquote(path)
      lang = unquote(lang)
      html = File.read!(Path.expand("../docs#{path}index.html", __DIR__))

      [_, json] = Regex.run(~r/<script type="application\/ld\+json">(.*?)<\/script>/s, html)
      graph = JSON.decode!(json)["@graph"]
      faq_page = Enum.find(graph, &(&1["@type"] == "FAQPage"))
      assert faq_page
      assert faq_page["@id"] == "https://www.kalyna.se/#faq"

      entries = PortfolioContent.faq(lang)
      assert length(faq_page["mainEntity"]) == length(entries)

      structured_entries =
        Enum.map(faq_page["mainEntity"], fn question ->
          assert question["@type"] == "Question"
          assert question["acceptedAnswer"]["@type"] == "Answer"

          %{
            question: question["name"],
            answer: question["acceptedAnswer"]["text"]
          }
        end)

      assert structured_entries == entries

      [faq_html] = Regex.run(~r/<section id="faq".*?<\/section>/s, html)

      visible_questions =
        ~r/<h3[^>]*>(.*?)<\/h3>/s
        |> Regex.scan(faq_html, capture: :all_but_first)
        |> List.flatten()
        |> Enum.map(&String.trim/1)

      visible_answers =
        ~r/<p[^>]*>(.*?)<\/p>/s
        |> Regex.scan(faq_html, capture: :all_but_first)
        |> List.flatten()
        |> Enum.map(&String.trim/1)

      assert visible_questions == Enum.map(entries, & &1.question)
      assert visible_answers == Enum.map(entries, & &1.answer)
      assert visible_questions == Enum.map(structured_entries, & &1.question)
      assert visible_answers == Enum.map(structured_entries, & &1.answer)
    end
  end

  defp render(:template, lang) do
    %{page: %{lang: lang}}
    |> Kalyna.HomePage.template()
    |> Phoenix.HTML.Safe.to_iodata()
    |> IO.iodata_to_binary()
  end

  defp render(:published, lang) do
    relative = if lang == "en", do: "en/index.html", else: "index.html"
    File.read!(Path.expand("../docs/#{relative}", __DIR__))
  end
end
