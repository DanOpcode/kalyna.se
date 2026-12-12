defmodule Kalyna.ExperienceTest do
  use ExUnit.Case, async: true

  for lang <- ["sv", "en"], source <- [:template, :published] do
    test "#{lang} #{source} retains the current and completed assignments" do
      lang = unquote(lang)

      html =
        case unquote(source) do
          :template ->
            %{page: %{lang: lang}}
            |> Kalyna.HomePage.template()
            |> Phoenix.HTML.Safe.to_iodata()
            |> IO.iodata_to_binary()

          :published ->
            relative = if lang == "en", do: "en/index.html", else: "index.html"
            File.read!(Path.expand("../docs/#{relative}", __DIR__))
        end

      dates = Regex.scan(~r/<time datetime="([0-9]{4})">([0-9]{4})<\/time>/, html)
      assert length(dates) == 26
      assert Enum.all?(dates, fn [_, datetime, text] -> datetime == text end)

      html = Regex.replace(~r/<\/?time\b[^>]*>/, html, "")
      cards = Regex.split(~r/<div\s+id="company-\d+"/, html) |> tl()
      assert length(cards) == 14
      imy = Enum.at(cards, 2)
      altero = Enum.at(cards, 3)
      assert imy =~ "2024–2026"
      assert altero =~ "2022–2025"
      refute html =~ "2024–pågående"
      refute html =~ "2024–present"
      refute html =~ "2022–pågående"
      refute html =~ "2022–present"

      carmenta = hd(cards)
      assert carmenta =~ "https://carmenta.com/"

      case unquote(source) do
        :template -> assert carmenta =~ "/images/company_logo_carmenta.svg"
        :published -> assert carmenta =~ ~r|/images/company_logo_carmenta-[0-9a-f]{16}\.svg|
      end

      assert carmenta =~ if(lang == "en", do: "2026–present", else: "2026–pågående")
      assert carmenta =~ if(lang == "en", do: "Show more", else: "Visa mer")
      assert carmenta =~ "content-company-1"

      for technology <- [".NET", "C#", "Docker", "Linux", "Windows"] do
        assert carmenta =~ technology
      end

      panel_numbers =
        Regex.scan(~r/id="content-company-(\d+)"/, html, capture: :all_but_first)
        |> List.flatten()
        |> Enum.map(&String.to_integer/1)

      assert Enum.sort(panel_numbers) == Enum.to_list(1..14)

      aqc = Enum.find(cards, &String.contains?(&1, "content-company-13"))
      assert aqc =~ ~s(href="https://www.aqc.se/")

      assert aqc =~
               if(lang == "en",
                 do: "for part of my assignment",
                 else: "under en del av mitt uppdrag"
               )

      assert aqc =~
               if(lang == "en",
                 do: "Consultant • Full-time • 2021–2021",
                 else: "Konsult • Anställd • 2021–2021"
               )

      bit_addict = Enum.find(cards, &String.contains?(&1, "content-company-14"))
      assert bit_addict =~ ~s(href="https://bitaddict.se/")

      assert bit_addict =~
               if(lang == "en",
                 do: "Consultant • Full-time • 2016–2020",
                 else: "Konsult • Anställd • 2016–2020"
               )

      assert bit_addict =~ if(lang == "en", do: "embedded systems", else: "inbyggda system")
    end
  end
end
