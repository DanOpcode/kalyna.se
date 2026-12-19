defmodule Kalyna.PortfolioContent do
  @moduledoc "Portfolio copy and document structure shared by HTML components and Markdown output."

  @shared %{
    vcard_path: "/daniel-jonsson.vcf",
    portrait_alt: "Daniel Jonsson",
    leadership_example_fragment: "#company-11",
    logo_src: "/images/logo.webp",
    company_name: "Kalyna Solutions AB",
    contact_fragment: "#contact",
    portrait_one_src: "/images/profile1.webp",
    portrait_one_srcset:
      "/images/profile1.webp 192w, /images/profile1-384.webp 384w, /images/profile1-576.webp 576w",
    portrait_one_sizes: "192px",
    fullstack_area: "Fullstack",
    backend_area: "Backend",
    devops_area: "DevOps",
    linux_platform: "Linux",
    windows_platform: "Windows",
    daily_diff_name: "Daily Diff",
    daily_diff_url: "https://news.kalyna.se/",
    daily_diff_image_src: "/images/daily-diff.webp",
    portrait_two_src: "/images/profile2.webp",
    kvadrat_logo_src: "/images/kvadrat-logo.svg",
    kvadrat_profile_url: "https://anlita.kvadrat.se/daniel-jonsson",
    email_url: "mailto:daniel@kalyna.se",
    email_address: "daniel@kalyna.se",
    phone_url: "tel:+46707329868",
    phone_number: "+46 70 732 98 68",
    signal_heading: "Signal",
    signal_username: "DanOpcode.01",
    telegram_heading: "Telegram",
    telegram_username: "@DanOpcode",
    telegram_url: "https://t.me/DanOpcode",
    gpg_help_url: "https://support.mozilla.org/en-US/kb/openpgp-thunderbird-howto-and-faq",
    gpg_fingerprint: "B94F 1E82 15E4 0860 4E02 B35E D724 EEFE D54E 4E35",
    gpg_openpgp_label: "keys.openpgp.org",
    gpg_openpgp_url:
      "https://keys.openpgp.org/vks/v1/by-fingerprint/B94F1E8215E408604E02B35ED724EEFED54E4E35",
    gpg_ubuntu_label: "Ubuntu",
    gpg_ubuntu_url:
      "https://keyserver.ubuntu.com/pks/lookup?op=get&search=0xB94F1E8215E408604E02B35ED724EEFED54E4E35",
    gpg_mailvelope_label: "Mailvelope",
    gpg_mailvelope_url:
      "https://keys.mailvelope.com/pks/lookup?op=get&search=0xB94F1E8215E408604E02B35ED724EEFED54E4E35",
    mastodon_heading: "Mastodon",
    mastodon_url: "https://mastodon.social/@DanOpcode",
    github_heading: "GitHub",
    x_heading: "X",
    linkedin_heading: "LinkedIn",
    linkedin_url: "https://linkedin.com/in/DanOpcode",
    github_url: "https://github.com/DanOpcode",
    x_url: "https://x.com/DanOpcode",
    blog_url: "https://www.danopcode.com/",
    youtube_heading: "YouTube",
    youtube_url: "https://www.youtube.com/@DanOpcode",
    kalyna_image_src: "/images/kalyna.webp",
    plant_url: "https://sv.wikipedia.org/wiki/Skogsolvon",
    song_url: "https://sv.wikipedia.org/wiki/Ett_r%C3%B6tt_olvon_vid_%C3%A4ngen",
    song_video_url: "https://www.youtube.com/watch?v=EV_vT0Vud5Q",
    full_stop: ".",
    company_registration: "559386-8457",
    company_registration_url:
      "https://foretagsinfo.bolagsverket.se/sok-foretagsinformation-web/foretag/5593868457",
    company_vat: "SE559386845701"
  }

  @faq [
    {:faq_availability_question, :faq_availability_answer},
    {:faq_remote_question, :faq_remote_answer},
    {:faq_engagement_question, :faq_engagement_answer},
    {:faq_technology_question, :faq_technology_answer},
    {:faq_team_question, :faq_team_answer},
    {:faq_start_question, :faq_start_answer}
  ]

  @sections [
    {:hero,
     [
       {:image, :logo_alt, :logo_src},
       {:heading, 1, [:company_name]},
       {:paragraph, [:tagline]},
       {:paragraph, [{:link, :contact_fragment, [:contact_heading]}]}
     ]},
    {:leadership,
     [
       {:heading, 2, [:leadership_heading]},
       {:paragraph, [:leadership_problem]},
       {:paragraph, [:leadership_offer]},
       {:paragraph, [{:link, :contact_fragment, [:leadership_contact]}]},
       {:heading, 3, [:leadership_example_heading]},
       {:paragraph, [:leadership_example]},
       {:paragraph, [{:link, :leadership_example_fragment, [:leadership_example_link]}]}
     ]},
    {:about,
     [
       {:image, :portrait_alt, :portrait_one_src},
       {:heading, 2, [:about_heading]},
       {:paragraph, [:about_background]},
       {:paragraph, [:about_approach]}
     ]},
    {:expertise,
     [
       {:heading, 2, [:expertise_heading]},
       {:heading, 3, [:roles_heading]},
       {:list, [[:team_leader_role], [:lead_developer_role], [:developer_role]]},
       {:heading, 3, [:areas_heading]},
       {:list, [[:fullstack_area], [:backend_area], [:devops_area]]},
       {:heading, 3, [:platforms_heading]},
       {:list, [[:linux_platform], [:windows_platform], [:web_platform]]}
     ]},
    {:daily_diff,
     [
       {:heading, 2, [:projects_heading]},
       {:heading, 3, [:daily_diff_name]},
       {:paragraph, [:daily_diff_tagline]},
       {:paragraph, [:daily_diff_description]},
       {:paragraph, [{:link, :daily_diff_url, [:daily_diff_read_label]}]},
       {:paragraph,
        [{:link, :daily_diff_url, [{:image, :daily_diff_image_alt, :daily_diff_image_src}]}]}
     ]},
    {:experience, :experience},
    {:architecture,
     [
       {:heading, 2, [:architecture_heading]},
       {:paragraph, [:architecture_approach]},
       {:heading, 3, [:architecture_agents_heading]},
       {:paragraph, [:architecture_agents]}
     ]},
    {:testimonial,
     [
       {:heading, 2, [:testimonial_heading]},
       {:quote, [:testimonial_quote]},
       {:paragraph, [:testimonial_attribution]}
     ]},
    {:personal,
     [
       {:image, :portrait_alt, :portrait_two_src},
       {:heading, 2, [:personal_heading]},
       {:paragraph, [:personal_background]},
       {:heading, 3, [:interests_heading]},
       {:list,
        [[:finance_interest], [:self_hosting_interest], [:elixir_interest], [:health_interest]]}
     ]},
    {:network,
     [
       {:image, :kvadrat_logo_alt, :kvadrat_logo_src},
       {:heading, 2, [:network_heading]},
       {:paragraph, [:network_description]},
       {:paragraph, [{:link, :kvadrat_profile_url, [:kvadrat_profile_label]}]}
     ]},
    {:contact,
     [
       {:heading, 2, [:contact_heading]},
       {:paragraph, [:contact_description]},
       {:heading, 3, [:email_heading]},
       {:paragraph, [{:link, :email_url, [:email_address]}]},
       {:heading, 4, [:gpg_heading]},
       {:paragraph, [:gpg_fingerprint_label, ": ", :gpg_fingerprint]},
       {:list,
        [
          [{:link, :gpg_openpgp_url, [:gpg_openpgp_label]}],
          [{:link, :gpg_ubuntu_url, [:gpg_ubuntu_label]}],
          [{:link, :gpg_mailvelope_url, [:gpg_mailvelope_label]}],
          [{:link, :gpg_help_url, [:gpg_help_label]}]
        ]},
       {:heading, 3, [:phone_heading]},
       {:paragraph, [{:link, :phone_url, [:phone_number]}]},
       {:heading, 3, [:linkedin_heading]},
       {:paragraph, [{:link, :linkedin_url, [:linkedin_label]}]},
       {:heading, 3, [:signal_heading]},
       {:paragraph, [:signal_username]},
       {:heading, 3, [:telegram_heading]},
       {:paragraph, [{:link, :telegram_url, [:telegram_username]}]}
     ]},
    {:community,
     [
       {:heading, 2, [:community_heading]},
       {:heading, 3, [:youtube_heading]},
       {:paragraph, [:youtube_description]},
       {:paragraph, [{:link, :youtube_url, [:youtube_label]}]},
       {:heading, 3, [:blog_heading]},
       {:paragraph, [:blog_description]},
       {:paragraph, [{:link, :blog_url, [:blog_label]}]},
       {:heading, 3, [:mastodon_heading]},
       {:paragraph, [:mastodon_description]},
       {:paragraph, [{:link, :mastodon_url, [:mastodon_label]}]},
       {:heading, 3, [:github_heading]},
       {:paragraph, [:github_description]},
       {:paragraph, [{:link, :github_url, [:github_label]}]},
       {:heading, 3, [:x_heading]},
       {:paragraph, [:x_description]},
       {:paragraph, [{:link, :x_url, [:x_label]}]}
     ]},
    {:about_kalyna,
     [
       {:image, :kalyna_image_alt, :kalyna_image_src},
       {:heading, 2, [:kalyna_heading]},
       {:paragraph,
        [
          :kalyna_intro,
          " ",
          {:link, :plant_url, [:plant_link_label]},
          :kalyna_symbolism,
          {:link, :song_url, [:song_link_label]},
          :song_history,
          " ",
          {:link, :song_video_url, [:song_video_label]},
          :full_stop
        ]}
     ]},
    {:company_information,
     [
       {:heading, 2, [:company_heading]},
       {:paragraph, [:legal_name_label, " ", :company_name]},
       {:paragraph,
        [:registration_label, " ", {:link, :company_registration_url, [:company_registration]}]},
       {:paragraph, [:vat_label, " ", :company_vat]},
       {:paragraph, [:location_label, " ", :company_location]},
       {:paragraph, [:registered_office_label, " ", :registered_office]},
       {:paragraph, [:tax_label, " ", :company_tax_status]},
       {:heading, 3, [:availability_heading]},
       {:paragraph, [:availability_description]}
     ]},
    {:faq,
     [
       {:heading, 2, [:faq_heading]}
       | Enum.flat_map(@faq, fn {question_key, answer_key} ->
           [{:heading, 3, [question_key]}, {:paragraph, [answer_key]}]
         end)
     ]}
  ]

  def sections, do: @sections

  def faq(lang) do
    Enum.map(@faq, fn {question_key, answer_key} ->
      %{
        question: copy(lang, question_key),
        answer: copy(lang, answer_key)
      }
    end)
  end

  def value(key), do: Map.fetch!(@shared, key)

  def copy(lang, :about_background = key) do
    lang
    |> Kalyna.Translations.t(key)
    |> String.replace("%{years}", Integer.to_string(Kalyna.Career.years_of_experience()))
  end

  def copy(lang, key) do
    case Map.fetch(@shared, key) do
      {:ok, value} -> value
      :error -> Kalyna.Translations.t(lang, key)
    end
  end
end
