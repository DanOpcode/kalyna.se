defmodule Kalyna.PortfolioParityTest do
  @moduledoc """
  Guards the HTML and Markdown descriptions of the portfolio against drifting apart.

  HTML comes from `Kalyna.PortfolioComponents` section modules and
  `Kalyna.ExperienceComponents`.
  Markdown comes from `Kalyna.PortfolioContent.sections/0` and
  `Kalyna.PortfolioMarkdown`. The checks compare the sections, the content keys,
  and the experience fields used by both renderers.

  A few differences are intentional and are listed below rather than ignored by
  broad text normalization:

    * HTML-only print/accessibility/presentation values: hero print contact
      details, portrait label, and CV download, responsive portrait metadata,
      the Daily Diff image link label, the vCard download, the plant/song link
      titles, and the experience "show more"/"show less" labels.
    * Markdown-only image alt text for the Kvadrat logo. The HTML logo is
      decorative and deliberately uses an empty alt attribute.

  Only section content is compared. The language and theme controls are site
  chrome rather than portfolio content, so they are outside the parity check.
  """

  use ExUnit.Case, async: true

  @root Path.expand("..", __DIR__)
  @portfolio_components Path.join(@root, "lib/components/portfolio_components.ex")
  @portfolio_components_dir Path.join(@root, "lib/components/portfolio_components")
  @experience_components Path.join(@root, "lib/components/experience_components.ex")
  @portfolio_markdown Path.join(@root, "lib/portfolio_markdown.ex")

  @html_only_keys %{
    hero: [:cv_download, :email_address, :email_url, :phone_number, :portrait_alt],
    about: [:portrait_one_sizes, :portrait_one_srcset],
    daily_diff: [:daily_diff_visit_label],
    contact: [:vcard_download, :vcard_path],
    about_kalyna: [:plant_link_title, :song_link_title, :song_video_title],
    experience: [:experience_show_more, :experience_show_less]
  }

  @markdown_only_keys %{network: [:kvadrat_logo_alt]}

  @experience_company_fields ~w(name url summary start_year end_year logo description projects)a
  @experience_project_fields ~w(title assignment benefit technologies)a
  @html_only_company_fields [:id]

  test "HTML and Markdown describe the same top-level sections" do
    html = html_manifest()
    markdown = markdown_manifest()

    assert_parity(section_errors(html.sections, markdown.sections))
  end

  test "HTML and Markdown use the same content keys for every section" do
    html = html_manifest()
    markdown = markdown_manifest()

    errors =
      html.sections
      |> Enum.concat(markdown.sections)
      |> Enum.uniq()
      |> Enum.flat_map(fn section ->
        key_errors(
          section,
          Map.get(html.keys, section, MapSet.new()),
          Map.get(markdown.keys, section, MapSet.new())
        )
      end)

    assert_parity(errors)
  end

  test "HTML and Markdown render the same experience company and project fields" do
    html = html_manifest()
    markdown = markdown_manifest()

    assert_parity(experience_field_errors(html, markdown))
  end

  test "the parity check reports a section, key, or experience field added to only one output" do
    portfolio_source = portfolio_component_source()
    experience_source = File.read!(@experience_components)
    markdown_source = File.read!(@portfolio_markdown)
    sections = Kalyna.PortfolioContent.sections()

    # A section that exists only in Markdown.
    html_without_network =
      html_manifest(
        String.replace(portfolio_source, "      <.network lang={@lang} />\n", ""),
        experience_source
      )

    assert_parity_error(
      section_errors(html_without_network.sections, markdown_manifest().sections),
      ":network"
    )

    # A section that exists only in HTML.
    html_with_extra_section =
      html_manifest(
        String.replace(
          portfolio_source,
          "      <.network lang={@lang} />\n",
          "      <.network lang={@lang} />\n      <.extra_section lang={@lang} />\n"
        ),
        experience_source
      )

    assert_parity_error(
      section_errors(html_with_extra_section.sections, markdown_manifest().sections),
      ":extra_section"
    )

    # A key that exists only in Markdown.
    markdown_with_extra_key =
      markdown_manifest(
        markdown_source,
        Enum.map(sections, fn
          {:network, blocks} -> {:network, blocks ++ [{:paragraph, [:only_in_markdown]}]}
          section -> section
        end)
      )

    html = html_manifest()

    assert_parity_error(
      key_errors(:network, html.keys[:network], markdown_with_extra_key.keys[:network]),
      ":only_in_markdown"
    )

    # A key that exists only in HTML.
    html_with_renamed_key =
      html_manifest(
        String.replace(
          portfolio_source,
          "{copy(@lang, :network_heading)}",
          "{copy(@lang, :network_heading_typo)}"
        ),
        experience_source
      )

    assert_parity_error(
      key_errors(
        :network,
        html_with_renamed_key.keys[:network],
        markdown_manifest().keys[:network]
      ),
      ":network_heading"
    )

    # An experience field that exists only in HTML.
    html_with_renamed_field =
      html_manifest(
        portfolio_source,
        String.replace(experience_source, "@project.benefit", "@project.benefit_typo")
      )

    assert_parity_error(
      experience_field_errors(html_with_renamed_field, markdown_manifest()),
      ":benefit"
    )

    # An experience field that exists only in Markdown.
    markdown_with_renamed_field =
      markdown_manifest(
        String.replace(markdown_source, "project.benefit", "project.benefit_typo"),
        sections
      )

    assert_parity_error(
      experience_field_errors(html, markdown_with_renamed_field),
      ":benefit"
    )
  end

  defp html_manifest do
    html_manifest(portfolio_component_source(), File.read!(@experience_components))
  end

  defp html_manifest(portfolio_source, experience_source) do
    portfolio = templates(portfolio_source)
    experience = templates(experience_source)

    sections =
      portfolio
      |> Map.fetch!(:portfolio)
      |> then(&Regex.scan(~r/<\.([a-z_]+)\b/, &1, capture: :all_but_first))
      |> List.flatten()
      |> Enum.map(&String.to_atom/1)

    keys =
      Map.new(sections, fn
        :experience ->
          experience_keys =
            experience
            |> Map.take([:experience, :experience_card, :experience_project, :experience_heading])
            |> Map.values()
            |> Enum.flat_map(&extract_html_keys/1)
            |> MapSet.new()

          {:experience, experience_keys}

        section ->
          {section, extract_html_keys(Map.get(portfolio, section, ""))}
      end)

    %{
      sections: sections,
      keys: keys,
      company_fields:
        experience
        |> Map.get(:experience, "")
        |> field_names("company")
        |> MapSet.difference(MapSet.new(@html_only_company_fields)),
      project_fields:
        experience
        |> Map.get(:experience_project, "")
        |> field_names("project")
    }
  end

  defp portfolio_component_source do
    section_sources =
      @portfolio_components_dir
      |> Path.join("**/*.ex")
      |> Path.wildcard()
      |> Enum.sort()
      |> Enum.map(&File.read!/1)

    Enum.join([File.read!(@portfolio_components) | section_sources], "\n")
  end

  defp markdown_manifest(
         markdown_source \\ File.read!(@portfolio_markdown),
         sections \\ Kalyna.PortfolioContent.sections()
       ) do
    keys =
      Map.new(sections, fn
        {:experience, :experience} ->
          {:experience, markdown_experience_keys(markdown_source)}

        {section, blocks} ->
          {section, content_keys(blocks)}
      end)

    %{
      sections: Enum.map(sections, &elem(&1, 0)),
      keys: keys,
      company_fields: field_names(markdown_source, "company"),
      project_fields: field_names(markdown_source, "project")
    }
  end

  defp templates(source) do
    {_, templates} =
      source
      |> Code.string_to_quoted!()
      |> Macro.prewalk(%{}, fn
        {kind, _, [{name, _, args}, [do: body]]} = node, acc
        when kind in [:def, :defp] and is_atom(name) and is_list(args) ->
          case template_texts(body) do
            [] -> {node, acc}
            texts -> {node, Map.put(acc, name, Enum.join(texts, "\n"))}
          end

        node, acc ->
          {node, acc}
      end)

    templates
  end

  defp template_texts(body) do
    {_, texts} =
      Macro.prewalk(body, [], fn
        {:sigil_H, _, [{:<<>>, _, [text]} | _]} = node, acc when is_binary(text) ->
          {node, [text | acc]}

        node, acc ->
          {node, acc}
      end)

    Enum.reverse(texts)
  end

  defp extract_html_keys(text) do
    static =
      [
        ~r/(?:copy|t)\(\s*@lang,\s*:([a-z0-9_]+)\s*\)/,
        ~r/value\(\s*:([a-z0-9_]+)\s*\)/,
        ~r/title=\{:([a-z0-9_]+)\}/
      ]
      |> Enum.flat_map(&Regex.scan(&1, text, capture: :all_but_first))
      |> List.flatten()
      |> Enum.map(&String.to_atom/1)

    MapSet.new(static ++ dynamic_html_keys(text))
  end

  defp dynamic_html_keys(text) do
    for [_, prefix, variable, suffix] <-
          Regex.scan(~r/:"([a-z0-9_]*)#\{(\w+)\}([a-z0-9_]*)"/, text),
        value <- loop_values(text, variable) do
      String.to_atom(prefix <> value <> suffix)
    end
  end

  defp loop_values(text, variable) do
    case Regex.run(~r/:for=\{\s*#{Regex.escape(variable)}\s*<-\s*\[([^\]]+)\]/, text) do
      [_, values] ->
        values
        |> then(&Regex.scan(~r/:([a-z0-9_]+)/, &1, capture: :all_but_first))
        |> List.flatten()

      _ ->
        []
    end
  end

  defp content_keys(blocks) do
    blocks
    |> Enum.flat_map(&block_keys/1)
    |> MapSet.new()
  end

  defp block_keys({:heading, _level, content}), do: inline_keys(content)
  defp block_keys({:paragraph, content}), do: inline_keys(content)
  defp block_keys({:quote, content}), do: inline_keys(content)
  defp block_keys({:list, items}), do: Enum.flat_map(items, &inline_keys/1)
  defp block_keys({:image, alt, src}), do: inline_keys([alt, src])
  defp block_keys(_block), do: []

  defp inline_keys(parts), do: Enum.flat_map(parts, &fragment_keys/1)

  defp fragment_keys({:translation, key}), do: [key]
  defp fragment_keys({:link, url, content}), do: inline_keys([url | content])
  defp fragment_keys({:image, alt, src}), do: inline_keys([alt, src])
  defp fragment_keys({:literal, _text}), do: []
  defp fragment_keys(key) when is_atom(key) and not is_nil(key), do: [key]
  defp fragment_keys(_part), do: []

  defp markdown_experience_keys(source) do
    source
    |> then(&Regex.scan(~r/:([a-z0-9_]+)/, &1, capture: :all_but_first))
    |> List.flatten()
    |> Enum.filter(&String.starts_with?(&1, "experience_"))
    |> Enum.map(&String.to_atom/1)
    |> MapSet.new()
  end

  defp field_names(source, receiver) do
    ~r/\b#{receiver}\.([a-z_]+)/
    |> Regex.scan(source, capture: :all_but_first)
    |> List.flatten()
    |> Enum.map(&String.to_atom/1)
    |> MapSet.new()
  end

  defp section_errors(html_sections, markdown_sections) do
    html = MapSet.new(html_sections)
    markdown = MapSet.new(markdown_sections)

    missing_from_markdown =
      html
      |> MapSet.difference(markdown)
      |> Enum.sort()
      |> Enum.map(&"HTML section #{inspect(&1)} is missing from Markdown")

    missing_from_html =
      markdown
      |> MapSet.difference(html)
      |> Enum.sort()
      |> Enum.map(&"Markdown section #{inspect(&1)} is missing from HTML")

    missing_from_markdown ++ missing_from_html
  end

  defp key_errors(section, html_keys, markdown_keys) do
    html_only =
      html_keys
      |> MapSet.difference(markdown_keys)
      |> MapSet.difference(MapSet.new(Map.get(@html_only_keys, section, [])))

    markdown_only =
      markdown_keys
      |> MapSet.difference(html_keys)
      |> MapSet.difference(MapSet.new(Map.get(@markdown_only_keys, section, [])))

    Enum.map(
      Enum.sort(html_only),
      &"HTML #{section} uses #{inspect(&1)} but Markdown does not"
    ) ++
      Enum.map(
        Enum.sort(markdown_only),
        &"Markdown #{section} uses #{inspect(&1)} but HTML does not"
      )
  end

  defp experience_field_errors(html, markdown) do
    missing_fields(@experience_company_fields, html.company_fields, "HTML", "company") ++
      missing_fields(@experience_company_fields, markdown.company_fields, "Markdown", "company") ++
      missing_fields(@experience_project_fields, html.project_fields, "HTML", "project") ++
      missing_fields(@experience_project_fields, markdown.project_fields, "Markdown", "project") ++
      field_diff_errors(html.company_fields, markdown.company_fields, "company") ++
      field_diff_errors(html.project_fields, markdown.project_fields, "project")
  end

  defp missing_fields(expected, actual, renderer, kind) do
    expected
    |> Enum.reject(&MapSet.member?(actual, &1))
    |> Enum.map(&"#{renderer} experience does not render #{kind} field #{inspect(&1)}")
  end

  defp field_diff_errors(html_fields, markdown_fields, kind) do
    html_only = MapSet.difference(html_fields, markdown_fields)
    markdown_only = MapSet.difference(markdown_fields, html_fields)

    Enum.map(
      Enum.sort(html_only),
      &"HTML experience uses #{kind} field #{inspect(&1)} but Markdown does not"
    ) ++
      Enum.map(
        Enum.sort(markdown_only),
        &"Markdown experience uses #{kind} field #{inspect(&1)} but HTML does not"
      )
  end

  defp assert_parity(errors) do
    assert errors == [], "Portfolio parity errors:\n" <> Enum.join(errors, "\n")
  end

  defp assert_parity_error(errors, expected) do
    assert Enum.any?(errors, &String.contains?(&1, expected)),
           "Expected a parity error mentioning #{expected}, got:\n#{Enum.join(errors, "\n")}"
  end
end
