defmodule Kalyna.Experience do
  @moduledoc "Portfolio experience content shared by HTML and Markdown."

  alias Kalyna.Translations

  def companies(lang) do
    Enum.map(company_data(), &localize_company(&1, lang))
  end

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
