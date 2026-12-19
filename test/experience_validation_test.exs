defmodule Kalyna.ExperienceValidationTest do
  use ExUnit.Case, async: true

  alias Kalyna.Experience

  @valid_company %{
    id: "company-test",
    name: "Example AB",
    url: "https://example.com/",
    summary: :devops_consultant,
    start_year: "2024",
    end_year: nil,
    logo: %{
      src: "/images/example.svg",
      width: 100,
      height: 50,
      alt: :carmenta_logo_alt,
      fill: false,
      monochrome: false
    },
    description: :carmenta_description,
    projects: [
      %{
        title: nil,
        assignment: :carmenta_assignment,
        benefit: :carmenta_benefit,
        technologies: ["Elixir", :technology_scrum]
      }
    ]
  }

  test "the bundled experience data is valid" do
    assert Experience.validate() == []
  end

  test "reports every invalid field with the company and project name" do
    invalid =
      @valid_company
      |> Map.put(:name, "")
      |> Map.put(:url, "example.com")
      |> Map.update!(:logo, &Map.put(&1, :width, 0))
      |> Map.update!(:projects, fn [project] ->
        [
          project
          |> Map.put(:title, nil)
          |> Map.put(:assignment, nil)
          |> Map.put(:technologies, ["", :not_a_real_translation_key])
        ]
      end)

    errors = Experience.validate([invalid])

    assert length(errors) >= 6

    assert Enum.any?(
             errors,
             &(&1 =~ ~s|company "company-test"| and &1 =~ "name must not be empty")
           )

    assert Enum.any?(errors, &(&1 =~ "url must be a valid absolute http(s) URL"))
    assert Enum.any?(errors, &(&1 =~ "logo.width must be a positive integer"))

    assert Enum.any?(
             errors,
             &(&1 =~ "project #1" and &1 =~ "must have a non-empty title or assignment")
           )

    assert Enum.any?(errors, &(&1 =~ "technology #1 must not be empty"))

    assert Enum.any?(
             errors,
             &(&1 =~ "technology #2 references an unknown translation key")
           )
  end

  test "includes the project title in project error messages" do
    invalid =
      Map.update!(@valid_company, :projects, fn [project] ->
        [%{project | title: :team_leader_role, assignment: nil, benefit: :unknown_benefit}]
      end)

    errors = Experience.validate([invalid])

    assert Enum.any?(
             errors,
             &(&1 =~
                 ~s|company "company-test" (Example AB) project #1 (Team leader)| and
                 &1 =~ "benefit references an unknown translation key")
           )
  end

  test "reports duplicate ids with both company names" do
    duplicate = Map.merge(@valid_company, %{id: "company-test", name: "Duplicate AB"})
    errors = Experience.validate([@valid_company, duplicate])

    assert [message] = Enum.filter(errors, &String.contains?(&1, "duplicate id"))
    assert message =~ ~s|company "company-test" (Duplicate AB)|
    assert message =~ ~s|already used by company "company-test" (Example AB)|
  end

  test "reports missing required fields and invalid logo metadata" do
    invalid =
      @valid_company
      |> Map.delete(:summary)
      |> Map.put(:start_year, "24")
      |> Map.put(:end_year, "soon")
      |> Map.put(:logo, %{
        src: "images/logo.svg",
        width: "100",
        height: -1,
        alt: :missing_alt_key,
        fill: nil,
        monochrome: "no"
      })
      |> Map.put(:projects, %{})

    errors = Experience.validate([invalid])

    assert Enum.any?(errors, &(&1 =~ "missing required field :summary"))
    assert Enum.any?(errors, &(&1 =~ "start_year must be a four-digit year string"))
    assert Enum.any?(errors, &(&1 =~ "end_year must be a four-digit year string"))
    assert Enum.any?(errors, &(&1 =~ "logo.src must be a non-empty root-relative path"))
    assert Enum.any?(errors, &(&1 =~ "logo.width must be a positive integer"))
    assert Enum.any?(errors, &(&1 =~ "logo.height must be a positive integer"))
    assert Enum.any?(errors, &(&1 =~ "logo.alt references an unknown translation key"))
    assert Enum.any?(errors, &(&1 =~ "logo.fill must be a boolean"))
    assert Enum.any?(errors, &(&1 =~ "logo.monochrome must be a boolean"))
    assert Enum.any?(errors, &(&1 =~ "projects must be a list"))
  end

  test "reports non-list and non-map inputs" do
    assert Experience.validate(:not_a_list) == [
             "experience data: expected a list of companies, got: :not_a_list"
           ]

    assert [message] = Experience.validate([:not_a_company])
    assert message =~ "company #1 must be a map"
  end
end
