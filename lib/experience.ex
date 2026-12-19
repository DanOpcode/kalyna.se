defmodule Kalyna.Experience do
  @moduledoc "Portfolio experience content shared by HTML and Markdown."

  alias Kalyna.Translations

  @typedoc "A translation key resolved for the requested language."
  @type translation_key :: atom()

  @typedoc "Text in the source data: either literal text or a translation key."
  @type source_text :: String.t() | translation_key()

  @typedoc "Localized logo metadata rendered in an experience card."
  @type logo :: %{
          required(:src) => String.t(),
          required(:width) => pos_integer(),
          required(:height) => pos_integer(),
          required(:alt) => String.t(),
          required(:fill) => boolean(),
          required(:monochrome) => boolean()
        }

  @typedoc "A localized project or assignment."
  @type project :: %{
          required(:title) => String.t() | nil,
          required(:assignment) => String.t() | nil,
          required(:benefit) => String.t() | nil,
          required(:technologies) => [String.t()]
        }

  @typedoc "A localized company and its projects."
  @type company :: %{
          required(:id) => String.t(),
          required(:name) => String.t(),
          required(:url) => String.t() | nil,
          required(:summary) => String.t(),
          required(:start_year) => String.t(),
          required(:end_year) => String.t() | nil,
          required(:logo) => logo(),
          required(:description) => String.t() | nil,
          required(:projects) => [project()]
        }

  @typedoc "Source logo metadata before localization."
  @type source_logo :: %{
          required(:src) => String.t(),
          required(:width) => pos_integer(),
          required(:height) => pos_integer(),
          required(:alt) => translation_key(),
          required(:fill) => boolean(),
          required(:monochrome) => boolean()
        }

  @typedoc "Source project data before localization."
  @type source_project :: %{
          required(:title) => translation_key() | nil,
          required(:assignment) => translation_key() | nil,
          required(:benefit) => translation_key() | nil,
          required(:technologies) => [source_text()]
        }

  @typedoc "Source company data before localization."
  @type source_company :: %{
          required(:id) => String.t(),
          required(:name) => source_text(),
          required(:url) => source_text() | nil,
          required(:summary) => translation_key(),
          required(:start_year) => String.t(),
          required(:end_year) => String.t() | nil,
          required(:logo) => source_logo(),
          required(:description) => translation_key() | nil,
          required(:projects) => [source_project()]
        }

  @required_logo_fields [:src, :width, :height, :alt, :fill, :monochrome]
  @required_project_fields [:title, :assignment, :benefit, :technologies]

  @doc "Returns the localized experience entries for a language."
  @spec companies(String.t()) :: [company()]
  def companies(lang) do
    Enum.map(company_data(), &localize_company(&1, lang))
  end

  @doc """
  Validates the bundled experience data and returns every validation error.

  An empty list means the data is valid.
  """
  @spec validate() :: [String.t()]
  def validate, do: validate(company_data())

  @doc """
  Validates source company maps and returns all errors found.

  Validation collects errors across all companies, logos, and projects
  instead of stopping at the first problem. Each error names the affected
  company and, where relevant, its project.
  """
  @spec validate([source_company()]) :: [String.t()]
  def validate(companies) when is_list(companies) do
    {errors, _seen_ids} =
      companies
      |> Enum.with_index(1)
      |> Enum.flat_map_reduce(%{}, fn {company, index}, seen_ids ->
        validate_company(company, index, seen_ids)
      end)

    errors
  end

  def validate(other) do
    ["experience data: expected a list of companies, got: #{inspect(other)}"]
  end

  defp validate_company(company, index, seen_ids) when is_map(company) do
    label = company_label(company, index)

    fields = [
      id: :id,
      name: :required_text,
      url: :optional_url,
      summary: :required_translation,
      start_year: :year,
      end_year: :optional_year,
      logo: :logo,
      description: :optional_translation,
      projects: :projects
    ]

    Enum.flat_map_reduce(fields, seen_ids, fn {field, kind}, seen ->
      case Map.fetch(company, field) do
        :error ->
          {["#{label}: missing required field #{format_field(field)}"], seen}

        {:ok, value} ->
          validate_company_field(field, kind, value, label, seen)
      end
    end)
  end

  defp validate_company(company, index, seen_ids) do
    {["experience data: company ##{index} must be a map, got: #{inspect(company)}"], seen_ids}
  end

  defp validate_company_field(:id, :id, id, label, seen) do
    cond do
      not non_empty_string?(id) ->
        {["#{label}: id must be a non-empty string, got: #{inspect(id)}"], seen}

      Map.has_key?(seen, id) ->
        {["#{label}: duplicate id #{inspect(id)} (already used by #{Map.get(seen, id)})"], seen}

      true ->
        {[], Map.put(seen, id, label)}
    end
  end

  defp validate_company_field(:name, :required_text, name, label, seen) do
    {source_text_errors(name, "#{label}: name"), seen}
  end

  defp validate_company_field(:url, :optional_url, nil, _label, seen), do: {[], seen}

  defp validate_company_field(:url, :optional_url, url, label, seen) do
    errors =
      case resolve_source_text(url) do
        {:ok, text} ->
          if valid_http_url?(text) do
            []
          else
            ["#{label}: url must be a valid absolute http(s) URL, got: #{inspect(text)}"]
          end

        :missing_translation ->
          ["#{label}: url references an unknown translation key #{inspect(url)}"]

        :invalid ->
          [
            "#{label}: url must be a valid http(s) URL, a known translation key, or nil, got: #{inspect(url)}"
          ]
      end

    {errors, seen}
  end

  defp validate_company_field(:summary, :required_translation, summary, label, seen) do
    {translation_errors(summary, "#{label}: summary"), seen}
  end

  defp validate_company_field(:start_year, :year, year, label, seen) do
    {year_errors(year, "#{label}: start_year"), seen}
  end

  defp validate_company_field(:end_year, :optional_year, nil, _label, seen), do: {[], seen}

  defp validate_company_field(:end_year, :optional_year, year, label, seen) do
    {year_errors(year, "#{label}: end_year"), seen}
  end

  defp validate_company_field(:logo, :logo, logo, label, seen) do
    {validate_logo(logo, "#{label}: logo"), seen}
  end

  defp validate_company_field(:description, :optional_translation, nil, _label, seen),
    do: {[], seen}

  defp validate_company_field(:description, :optional_translation, description, label, seen) do
    {translation_errors(description, "#{label}: description"), seen}
  end

  defp validate_company_field(:projects, :projects, projects, label, seen)
       when is_list(projects) do
    errors =
      projects
      |> Enum.with_index(1)
      |> Enum.flat_map(fn {project, index} -> validate_project(project, index, label) end)

    {errors, seen}
  end

  defp validate_company_field(:projects, :projects, projects, label, seen) do
    {["#{label}: projects must be a list, got: #{inspect(projects)}"], seen}
  end

  defp validate_logo(logo, prefix) when is_map(logo) do
    Enum.flat_map(@required_logo_fields, fn field ->
      case Map.fetch(logo, field) do
        :error ->
          ["#{prefix} missing required field #{format_field(field)}"]

        {:ok, value} ->
          validate_logo_field(field, value, prefix)
      end
    end)
  end

  defp validate_logo(logo, prefix) do
    ["#{prefix} must be a map, got: #{inspect(logo)}"]
  end

  defp validate_logo_field(:src, src, prefix) do
    if non_empty_string?(src) and (String.starts_with?(src, "/") or valid_http_url?(src)) do
      []
    else
      [
        "#{prefix}.src must be a non-empty root-relative path or valid http(s) URL, got: #{inspect(src)}"
      ]
    end
  end

  defp validate_logo_field(field, value, prefix) when field in [:width, :height] do
    if is_integer(value) and value > 0 do
      []
    else
      ["#{prefix}.#{field} must be a positive integer, got: #{inspect(value)}"]
    end
  end

  defp validate_logo_field(:alt, alt, prefix), do: translation_errors(alt, "#{prefix}.alt")

  defp validate_logo_field(field, value, prefix) when field in [:fill, :monochrome] do
    if is_boolean(value) do
      []
    else
      ["#{prefix}.#{field} must be a boolean, got: #{inspect(value)}"]
    end
  end

  defp validate_project(project, index, company_label) when is_map(project) do
    label =
      project
      |> project_label(index, company_label)

    missing_errors =
      Enum.flat_map(@required_project_fields, fn field ->
        if Map.has_key?(project, field) do
          []
        else
          ["#{label}: missing required field #{format_field(field)}"]
        end
      end)

    field_errors =
      Enum.flat_map(@required_project_fields, fn field ->
        case Map.fetch(project, field) do
          :error -> []
          {:ok, value} -> validate_project_field(field, value, label)
        end
      end)

    presence_errors =
      if Map.has_key?(project, :title) and Map.has_key?(project, :assignment) and
           not project_has_title_or_assignment?(project) do
        ["#{label}: must have a non-empty title or assignment"]
      else
        []
      end

    missing_errors ++ field_errors ++ presence_errors
  end

  defp validate_project(project, index, company_label) do
    ["#{company_label} project ##{index}: must be a map, got: #{inspect(project)}"]
  end

  defp validate_project_field(field, nil, _label)
       when field in [:title, :assignment, :benefit],
       do: []

  defp validate_project_field(field, value, label)
       when field in [:title, :assignment, :benefit] do
    translation_errors(value, "#{label}: #{field}")
  end

  defp validate_project_field(:technologies, technologies, label) when is_list(technologies) do
    technologies
    |> Enum.with_index(1)
    |> Enum.flat_map(fn {technology, index} ->
      case resolve_source_text(technology) do
        {:ok, text} ->
          if String.trim(text) == "" do
            ["#{label}: technology ##{index} must not be empty"]
          else
            []
          end

        :missing_translation ->
          [
            "#{label}: technology ##{index} references an unknown translation key #{inspect(technology)}"
          ]

        :invalid ->
          [
            "#{label}: technology ##{index} must be a non-empty string or known translation key, got: #{inspect(technology)}"
          ]
      end
    end)
  end

  defp validate_project_field(:technologies, technologies, label) do
    ["#{label}: technologies must be a list, got: #{inspect(technologies)}"]
  end

  defp source_text_errors(value, prefix) do
    case resolve_source_text(value) do
      {:ok, text} ->
        if String.trim(text) == "", do: ["#{prefix} must not be empty"], else: []

      :missing_translation ->
        ["#{prefix} references an unknown translation key #{inspect(value)}"]

      :invalid ->
        ["#{prefix} must be a non-empty string or known translation key, got: #{inspect(value)}"]
    end
  end

  defp translation_errors(value, prefix) do
    cond do
      is_nil(value) or not is_atom(value) ->
        ["#{prefix} must be a translation key, got: #{inspect(value)}"]

      not translation_key?(value) ->
        ["#{prefix} references an unknown translation key #{inspect(value)}"]

      String.trim(Translations.t("en", value)) == "" ->
        ["#{prefix} must not translate to an empty string"]

      true ->
        []
    end
  end

  defp year_errors(year, prefix) do
    if is_binary(year) and Regex.match?(~r/^\d{4}$/, year) do
      []
    else
      ["#{prefix} must be a four-digit year string, got: #{inspect(year)}"]
    end
  end

  defp resolve_source_text(value) when is_binary(value), do: {:ok, value}

  defp resolve_source_text(value) when is_atom(value) and not is_nil(value) do
    if translation_key?(value) do
      {:ok, Translations.t("en", value)}
    else
      :missing_translation
    end
  end

  defp resolve_source_text(_value), do: :invalid

  defp translation_key?(key) when is_atom(key) and not is_nil(key) do
    key in Translations.keys("sv") and key in Translations.keys("en")
  end

  defp present_source_text?(nil), do: false

  defp present_source_text?(value) do
    case resolve_source_text(value) do
      {:ok, text} -> String.trim(text) != ""
      _ -> false
    end
  end

  defp project_has_title_or_assignment?(project) do
    Enum.any?([Map.get(project, :title), Map.get(project, :assignment)], &present_source_text?/1)
  end

  defp valid_http_url?(url) when is_binary(url) do
    not String.match?(url, ~r/\s/) and
      case URI.parse(url) do
        %URI{scheme: scheme, host: host}
        when scheme in ["http", "https"] and is_binary(host) and host != "" ->
          true

        _ ->
          false
      end
  end

  defp non_empty_string?(value) when is_binary(value), do: String.trim(value) != ""
  defp non_empty_string?(_value), do: false

  defp company_label(company, index) do
    id =
      case Map.get(company, :id) do
        id when is_binary(id) and id != "" -> id
        _ -> "##{index}"
      end

    name =
      company
      |> Map.get(:name)
      |> resolved_text()
      |> String.trim()

    if name == "" do
      "company #{inspect(id)}"
    else
      "company #{inspect(id)} (#{name})"
    end
  end

  defp project_label(project, index, company_label) do
    title =
      project
      |> Map.get(:title)
      |> resolved_text()
      |> String.trim()

    if title == "" do
      "#{company_label} project ##{index}"
    else
      "#{company_label} project ##{index} (#{title})"
    end
  end

  defp resolved_text(value) do
    case resolve_source_text(value) do
      {:ok, text} -> text
      _ -> ""
    end
  end

  defp format_field(field), do: inspect(field)

  defp localize_company(company, lang) do
    %{
      company
      | name: localize(company.name, lang),
        url: localize(company.url, lang),
        summary: Translations.t(lang, company.summary),
        description: translate_optional(lang, company.description),
        logo: %{company.logo | alt: Translations.t(lang, company.logo.alt)},
        projects: Enum.map(company.projects, &localize_project(&1, lang))
    }
  end

  defp localize_project(project, lang) do
    %{
      project
      | title: translate_optional(lang, project.title),
        assignment: translate_optional(lang, project.assignment),
        benefit: translate_optional(lang, project.benefit),
        technologies: Enum.map(project.technologies, &localize(&1, lang))
    }
  end

  defp localize(nil, _lang), do: nil
  defp localize(text, _lang) when is_binary(text), do: text
  defp localize(key, lang), do: Translations.t(lang, key)

  defp translate_optional(_lang, nil), do: nil
  defp translate_optional(lang, key), do: Translations.t(lang, key)

  defp company_data do
    [
      %{
        id: "company-1",
        name: "Carmenta",
        url: "https://carmenta.com/",
        summary: :devops_consultant,
        start_year: "2026",
        end_year: nil,
        logo: %{
          src: "/images/company_logo_carmenta.svg",
          width: 512,
          height: 94,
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
            technologies: [
              ".NET",
              "C#",
              "Docker",
              "Podman",
              "Linux",
              "Windows",
              "Visual Studio",
              "Ansible",
              "VMware",
              "WSL",
              "SQL",
              "PostgreSQL",
              "GitLab",
              :technology_scrum
            ]
          }
        ]
      },
      %{
        id: "company-2",
        name: "Re:it",
        url: "https://reit.se/",
        summary: :lead_developer_consultant,
        start_year: "2023",
        end_year: nil,
        logo: %{
          src: "/images/company_logo_reit.svg",
          width: 161,
          height: 59,
          alt: :reit_logo_alt,
          fill: false,
          monochrome: true
        },
        description: :reit_description,
        projects: [
          %{
            title: nil,
            assignment: :reit_assignment,
            benefit: :reit_benefit,
            technologies: [
              "C#",
              ".NET",
              "ASP.NET",
              "Blazor",
              "Azure",
              "Azure DevOps",
              "Entity Framework",
              "BankID",
              "JWT",
              "SQL Server",
              "SQL Server Management Studio (SSMS)",
              "HTTP",
              "REST API",
              "Git",
              "GitHub",
              "GitHub Actions",
              "Windows 11",
              "Visual Studio",
              "Rider",
              "ChatGPT Codex",
              "Claude Code",
              :technology_agentic_development,
              :technology_scrum
            ]
          }
        ]
      },
      %{
        id: "company-3",
        name: :imy_name,
        url: :imy_url,
        summary: :devops_consultant,
        start_year: "2024",
        end_year: "2026",
        logo: %{
          src: "/images/company_logo_imy.svg",
          width: 1567,
          height: 284,
          alt: :imy_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :imy_description,
        projects: [
          %{
            title: nil,
            assignment: :imy_assignment,
            benefit: :imy_benefit,
            technologies: [
              "C#",
              ".NET",
              "Blazor",
              "Azure DevOps",
              "ASP.NET Core",
              "Entity Framework",
              "SQL Server",
              "SQL Server Management Studio (SSMS)",
              :technology_rest_apis,
              "Git",
              "ChatGPT",
              :technology_scrum,
              "Visual Studio",
              "Windows 10"
            ]
          }
        ]
      },
      %{
        id: "company-4",
        name: "Altero Consulting",
        url: "https://alteroconsulting.se/",
        summary: :developer_consultant,
        start_year: "2022",
        end_year: "2025",
        logo: %{
          src: "/images/company_logo_altero.webp",
          width: 429,
          height: 223,
          alt: :altero_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :altero_description,
        projects: [
          %{
            title: nil,
            assignment: :altero_assignment,
            benefit: :altero_benefit,
            technologies: [
              "SQL",
              "SQL Server",
              "SQL Server Management Studio (SSMS)",
              "SQL Server Integration Services (SSIS)",
              "C#",
              ".NET Framework",
              "Python",
              "HTTP",
              "REST API",
              "Git",
              "Windows 10",
              "Windows 11",
              "Windows Server",
              "Visual Studio",
              "Visma",
              :technology_kanban
            ]
          }
        ]
      },
      %{
        id: "company-5",
        name: "IdAgree",
        url: nil,
        summary: :developer_cofounder,
        start_year: "2024",
        end_year: "2024",
        logo: %{
          src: "/images/company_logo_idagree.webp",
          width: 200,
          height: 200,
          alt: :idagree_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :idagree_description,
        projects: [
          %{
            title: nil,
            assignment: :idagree_assignment,
            benefit: :idagree_benefit,
            technologies: [
              "C#",
              ".NET",
              "ASP.NET",
              "Blazor",
              "Azure",
              "Azure App Service",
              "Azure SQL Database",
              "Entity Framework",
              "SQL Server",
              "SQL Server Management Studio (SSMS)",
              "HTML",
              "CSS",
              "HTTP",
              "REST API",
              "Git",
              "GitHub",
              "GitHub Actions",
              "Rider"
            ]
          }
        ]
      },
      %{
        id: "company-6",
        name: "Carnegie Investment Bank",
        url: :carnegie_url,
        summary: :developer_scrum_master,
        start_year: "2021",
        end_year: "2022",
        logo: %{
          src: "/images/company_logo_carnegie.svg",
          width: 320,
          height: 112,
          alt: :carnegie_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :carnegie_description,
        projects: [
          %{
            title: nil,
            assignment: :carnegie_assignment,
            benefit: :carnegie_benefit,
            technologies: [
              "C#",
              ".NET",
              "ASP.NET",
              "Entity Framework",
              "SQL",
              "SQL Server",
              "SQL Server Management Studio (SSMS)",
              "WPF",
              "Telerik UI for WPF",
              "xUnit.net",
              "Azure DevOps",
              "HTML",
              "CSS",
              "JavaScript",
              "Bootstrap",
              "Python",
              "RabbitMQ",
              "JSON",
              "HTTP",
              "REST API",
              "gRPC",
              "FIX",
              "QuickFIX",
              "Git",
              "Windows 10",
              "Windows Server",
              "Visual Studio",
              :technology_microservices,
              :technology_safe
            ]
          }
        ]
      },
      %{
        id: "company-13",
        name: "AQC Sweden AB",
        url: "https://www.aqc.se/",
        summary: :consultant_employee,
        start_year: "2021",
        end_year: "2021",
        logo: %{
          src: "/images/company_logo_aqc.webp",
          width: 313,
          height: 150,
          alt: :aqc_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :aqc_description,
        projects: []
      },
      %{
        id: "company-7",
        name: "Cellink",
        url: "https://www.cellink.com/",
        summary: :team_leader_developer_consultant,
        start_year: "2019",
        end_year: "2021",
        logo: %{
          src: "/images/company_logo_cellink.svg",
          width: 1512,
          height: 319,
          alt: :cellink_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :cellink_description,
        projects: [
          %{
            title: :team_leader_role,
            assignment: :cellink_lead_assignment,
            benefit: :cellink_lead_benefit,
            technologies: [
              "C#",
              ".NET Framework",
              "WPF",
              "Prism",
              "MSTest",
              "MQTT",
              "JSON",
              "HTTP",
              "REST API",
              "Azure DevOps",
              "Jira",
              "Confluence",
              "Python",
              "AWS",
              "Balsamiq",
              "Figma",
              "Git",
              "Windows 10",
              "Visual Studio",
              :technology_scrum
            ]
          },
          %{
            title: :cellink_dotnet_title,
            assignment: :cellink_dotnet_assignment,
            benefit: :cellink_dotnet_benefit,
            technologies: [
              "C#",
              ".NET Framework",
              "WPF",
              "Prism",
              "MSTest",
              "Microsoft UI Automation",
              "MQTT",
              "JSON",
              "HTTP",
              "REST API",
              "Azure DevOps",
              "Jira",
              "Git",
              "Windows 10",
              "Visual Studio",
              :technology_kanban
            ]
          },
          %{
            title: :cellink_embedded_title,
            assignment: :cellink_embedded_assignment,
            benefit: :cellink_embedded_benefit,
            technologies: [
              "C++17",
              "GCC",
              "Google Test (gtest)",
              "Yocto",
              "Linux",
              "CMake",
              "Jenkins",
              "MQTT",
              "JSON",
              "HTTP",
              "REST API",
              "SQL",
              "SQLite",
              "Python",
              "C",
              "Marlin Firmware",
              "Jira",
              "Git",
              "Visual Studio Code",
              :technology_kanban
            ]
          }
        ]
      },
      %{
        id: "company-8",
        name: "Avarn Security",
        url: :avarn_url,
        summary: :security_guard,
        start_year: "2020",
        end_year: "2021",
        logo: %{
          src: "/images/company_logo_avarn.webp",
          width: 264,
          height: 72,
          alt: :avarn_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :avarn_description,
        projects: [
          %{
            title: nil,
            assignment: :avarn_assignment,
            benefit: nil,
            technologies: []
          }
        ]
      },
      %{
        id: "company-9",
        name: "Lab Gruppen",
        url: "https://labgruppen.com/",
        summary: :developer_consultant,
        start_year: "2020",
        end_year: "2020",
        logo: %{
          src: "/images/company_logo_labgruppen.webp",
          width: 1809,
          height: 155,
          alt: :lab_gruppen_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :lab_gruppen_description,
        projects: [
          %{
            title: nil,
            assignment: :lab_gruppen_assignment,
            benefit: :lab_gruppen_benefit,
            technologies: [
              "C",
              "Linux",
              :technology_real_time_operating_systems,
              "Jira",
              "Eclipse",
              :technology_kanban
            ]
          }
        ]
      },
      %{
        id: "company-10",
        name: "Mentice",
        url: "https://www.mentice.com/",
        summary: :lead_developer_consultant,
        start_year: "2017",
        end_year: "2019",
        logo: %{
          src: "/images/company_logo_mentice.svg",
          width: 1529,
          height: 253,
          alt: :mentice_logo_alt,
          fill: true,
          monochrome: false
        },
        description: :mentice_description,
        projects: [
          %{
            title: :mentice_ios_title,
            assignment: :mentice_ios_assignment,
            benefit: :mentice_ios_benefit,
            technologies: [
              "Swift",
              "UIKit",
              "SceneKit",
              "OpenGL",
              "BLE",
              "Blender",
              "GIMP",
              "SolidWorks",
              "Python",
              "Jira",
              "Git",
              "Xcode",
              :technology_kanban
            ]
          },
          %{
            title: :mentice_web_title,
            assignment: :mentice_web_assignment,
            benefit: :mentice_web_benefit,
            technologies: [
              "Python",
              "Django",
              "SQLite",
              "HTML",
              "CSS",
              "JavaScript",
              "jQuery",
              "jQuery UI",
              "JSON",
              "Java",
              "Balsamiq",
              "Windows 10",
              "Visual Studio Code",
              :technology_kanban
            ]
          }
        ]
      },
      %{
        id: "company-11",
        name: "Consilium Marine & Safety",
        url: "https://www.consiliumsafety.com/",
        summary: :technical_lead_consultant,
        start_year: "2016",
        end_year: "2020",
        logo: %{
          src: "/images/company_logo_consilium.svg",
          width: 187,
          height: 32,
          alt: :consilium_logo_alt,
          fill: true,
          monochrome: false
        },
        description: :consilium_description,
        projects: [
          %{
            title: :consilium_configuration_title,
            assignment: :consilium_configuration_assignment,
            benefit: :consilium_configuration_benefit,
            technologies: [
              "C#",
              ".NET Framework",
              "WPF",
              "AvalonEdit",
              "NUnit",
              "Microsoft UI Automation",
              "C++",
              "MSVC",
              "API",
              "Balsamiq",
              "Jira",
              "Git",
              "Windows 10",
              "Visual Studio",
              :technology_kanban
            ]
          },
          %{
            title: :consilium_fire_alarm_title,
            assignment: :consilium_fire_alarm_assignment,
            benefit: :consilium_fire_alarm_benefit,
            technologies: [
              "C#",
              ".NET Framework",
              "WPF",
              "WCF",
              "Entity Framework",
              "C++14",
              "MSVC",
              "Modbus",
              "MFC",
              "SQL Server",
              "SQL Server Management Studio (SSMS)",
              "AutoCAD",
              "Jira",
              "Git",
              "VirtualBox",
              "Windows 7",
              "Windows 10",
              "Visual Studio",
              "Visual C++ 6.0",
              :technology_kanban
            ]
          },
          %{
            title: :consilium_plm_title,
            assignment: :consilium_plm_assignment,
            benefit: :consilium_plm_benefit,
            technologies: [
              "C#",
              ".NET Framework",
              "Aras Innovator",
              "HTML",
              "CSS",
              "JavaScript",
              "HTTP",
              "SQL Server",
              "SQL Server Management Studio (SSMS)",
              "Jira",
              "Git",
              "Windows 10",
              "Windows Server",
              "Visual Studio",
              :technology_kanban
            ]
          }
        ]
      },
      %{
        id: "company-14",
        name: "Bit Addict",
        url: "https://bitaddict.se/",
        summary: :consultant_employee,
        start_year: "2016",
        end_year: "2020",
        logo: %{
          src: "/images/company_logo_bitaddict.webp",
          width: 250,
          height: 74,
          alt: :bit_addict_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :bit_addict_description,
        projects: [
          %{
            title: nil,
            assignment: :bit_addict_assignment,
            benefit: :bit_addict_benefit,
            technologies: [
              "C",
              "C#",
              "C++",
              "Java",
              "JavaScript",
              "Python",
              "Swift",
              "Windows",
              "iOS",
              :technology_embedded_systems,
              :technology_web_development
            ]
          }
        ]
      },
      %{
        id: "company-12",
        name: "Ericsson",
        url: "https://www.ericsson.com/",
        summary: :developer_employee,
        start_year: "2015",
        end_year: "2016",
        logo: %{
          src: "/images/company_logo_ericsson.svg",
          width: 214,
          height: 45,
          alt: :ericsson_logo_alt,
          fill: false,
          monochrome: false
        },
        description: :ericsson_description,
        projects: [
          %{
            title: nil,
            assignment: :ericsson_assignment,
            benefit: :ericsson_benefit,
            technologies: [
              "Python",
              "Pandas",
              "Flask",
              "Pywin32",
              "Named pipe",
              "SQLite",
              "SQL",
              "Excel",
              "HTML",
              "CSS",
              "Bootstrap",
              "JSON",
              "Git",
              "Windows 7",
              "PyCharm",
              :technology_kanban
            ]
          }
        ]
      }
    ]
  end
end
