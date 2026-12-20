defmodule Kalyna.StructuredDataTest do
  use ExUnit.Case, async: true

  test "published homepages link Daniel, his company, its service, and the website" do
    for {path, lang, role, area} <- [
          {"/", "sv", "Systemutvecklare", "Stockholm, Sverige"},
          {"/en/", "en", "Software developer", "Stockholm, Sweden"}
        ] do
      html = File.read!(Path.expand("../docs#{path}index.html", __DIR__))
      [_, json] = Regex.run(~r/<script type="application\/ld\+json">(.*?)<\/script>/s, html)
      data = JSON.decode!(json)
      assert data["@context"] == "https://schema.org"
      graph = Map.new(data["@graph"], &{&1["@type"], &1})
      organization = Map.fetch!(graph, "Organization")
      website = Map.fetch!(graph, "WebSite")
      person = Map.fetch!(graph, "Person")
      service = Map.fetch!(graph, "Service")
      university = Map.fetch!(graph, "CollegeOrUniversity")
      faq_page = Map.fetch!(graph, "FAQPage")
      assert organization["@type"] == "Organization"
      assert organization["@id"] == "https://www.kalyna.se/#organization"
      assert organization["name"] == "Kalyna Solutions AB"
      assert organization["url"] == "https://www.kalyna.se/"
      assert organization["logo"] == "https://www.kalyna.se/images/favicon-512x512.png"
      assert website["@type"] == "WebSite"
      assert website["publisher"]["@id"] == organization["@id"]
      assert website["inLanguage"] == ["sv", "en"]
      assert person["@id"] == "https://www.kalyna.se/#daniel-jonsson"
      assert person["name"] == "Daniel Jonsson"
      assert person["alternateName"] == "DanOpcode"
      assert is_binary(person["description"])
      assert organization["legalName"] == Kalyna.PortfolioContent.value(:company_name)
      assert organization["vatID"] == Kalyna.PortfolioContent.value(:company_vat)
      assert organization["telephone"] == Kalyna.PortfolioContent.value(:phone_number)

      assert organization["address"] == %{
               "@type" => "PostalAddress",
               "addressLocality" => "Lidingö",
               "addressRegion" => "Stockholm County",
               "addressCountry" => "SE"
             }

      assert service["@id"] == "https://www.kalyna.se/#software-development-consulting"
      assert service["provider"] == %{"@id" => organization["@id"]}
      assert service["areaServed"] == area
      assert service["serviceType"] == Kalyna.PortfolioContent.copy(lang, :fullstack_area)
      assert university["@id"] == "https://www.kalyna.se/#chalmers-university-of-technology"
      assert university["name"] == "Chalmers University of Technology"
      assert person["alumniOf"] == %{"@id" => university["@id"]}
      assert faq_page["@id"] == "https://www.kalyna.se/#faq"
      assert length(faq_page["mainEntity"]) in 5..8

      assert person["knowsAbout"] ==
               Enum.map(
                 [:fullstack_area, :backend_area, :devops_area],
                 &Kalyna.PortfolioContent.copy(lang, &1)
               )

      ids = Enum.map(data["@graph"], & &1["@id"])
      assert Enum.all?(ids, &(is_binary(&1) and &1 != ""))
      assert length(Enum.uniq(ids)) == length(ids)

      for node <- data["@graph"], reference <- id_references(Map.delete(node, "@id")) do
        assert reference in ids
      end

      assert person["jobTitle"] == role
      assert person["url"] == "https://www.kalyna.se/#about"
      assert person["image"] == "https://www.kalyna.se/images/profile1-576.webp"
      assert person["worksFor"] == %{"@id" => organization["@id"]}
      assert website["about"] == %{"@id" => person["@id"]}

      assert person["sameAs"] == [
               "https://anlita.kvadrat.se/daniel-jonsson",
               "https://mastodon.social/@DanOpcode",
               "https://linkedin.com/in/DanOpcode",
               "https://www.youtube.com/@DanOpcode",
               "https://x.com/DanOpcode",
               "https://github.com/DanOpcode",
               "https://www.danopcode.com/"
             ]

      for key <- [
            :kvadrat_profile_url,
            :mastodon_url,
            :linkedin_url,
            :youtube_url,
            :blog_url,
            :x_url,
            :github_url
          ] do
        assert html =~ ~s(href="#{Kalyna.PortfolioContent.value(key)}")
      end
    end
  end

  test "organization data stays on homepages" do
    for path <- ["/", "/en/", "/articles/example/"] do
      html =
        %{
          page: %{lang: "en", permalink: path},
          site: %{config: %{url: "https://www.kalyna.se"}},
          inner_content: []
        }
        |> Kalyna.RootLayout.template()
        |> IO.iodata_to_binary()

      assert String.contains?(html, "application/ld+json") == path in ["/", "/en/"]
    end
  end

  defp id_references(%{"@id" => id} = value),
    do: [id | id_references(Map.delete(value, "@id"))]

  defp id_references(value) when is_map(value), do: id_references(Map.values(value))
  defp id_references(value) when is_list(value), do: Enum.flat_map(value, &id_references/1)
  defp id_references(_value), do: []
end
