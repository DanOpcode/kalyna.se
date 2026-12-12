defmodule Kalyna.CareerTest do
  use ExUnit.Case, async: true

  @root Path.expand("..", __DIR__)

  test "start year matches the earliest documented professional assignment" do
    earliest =
      Kalyna.Experience.companies("sv")
      |> Enum.map(&String.to_integer(&1.start_year))
      |> Enum.min()

    assert Kalyna.Career.start_year() == earliest
  end

  test "years of experience derive from the shared start year" do
    start_year = Kalyna.Career.start_year()

    for offset <- [0, 1, 4, 11] do
      assert Kalyna.Career.years_of_experience(start_year + offset) == offset
    end

    assert Kalyna.Career.years_of_experience() ==
             Kalyna.Career.years_of_experience(DateTime.utc_now().year)
  end

  test "localized copy keeps the experience placeholder instead of a hardcoded count" do
    swedish = Kalyna.Translations.t("sv", :about_background)
    english = Kalyna.Translations.t("en", :about_background)

    for text <- [swedish, english] do
      assert text =~ "%{years}+"
      refute text =~ ~r/\b\d+\+/
    end
  end

  for lang <- ["sv", "en"], source <- [:html, :markdown] do
    test "#{lang} live #{source} uses the computed experience" do
      lang = unquote(lang)
      years = Kalyna.Career.years_of_experience()

      expected =
        if lang == "en",
          do: "I am a software developer with #{years}+ years of professional experience",
          else: "Jag är en systemutvecklare med #{years}+ års erfarenhet"

      content =
        case unquote(source) do
          :html ->
            %{page: %{lang: lang}}
            |> Kalyna.HomePage.template()
            |> Phoenix.HTML.Safe.to_iodata()
            |> IO.iodata_to_binary()

          :markdown ->
            Kalyna.PortfolioMarkdown.render(lang, "https://www.kalyna.se")
        end

      assert content =~ expected
      refute content =~ "%{years}"
    end
  end

  test "committed portfolio artifacts share one experience count" do
    patterns = %{
      "index.html" => ~r/Jag är en systemutvecklare med (\d+)\+ års erfarenhet/,
      "index.md" => ~r/Jag är en systemutvecklare med (\d+)\+ års erfarenhet/,
      "en/index.html" =>
        ~r/I am a software developer with (\d+)\+ years of professional experience/,
      "en/index.md" => ~r/I am a software developer with (\d+)\+ years of professional experience/
    }

    counts =
      for {relative, pattern} <- patterns do
        content = File.read!(Path.join(@root, "docs/#{relative}"))
        refute content =~ "%{years}"
        [_, years] = Regex.run(pattern, content)
        years
      end

    assert length(Enum.uniq(counts)) == 1
  end
end
