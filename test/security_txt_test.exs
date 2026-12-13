defmodule Kalyna.SecurityTxtTest do
  use ExUnit.Case, async: true

  alias Mix.Tasks.Kalyna.SecurityTxt

  @source Path.expand("../extra/.well-known/security.txt", __DIR__)
  @published Path.expand("../docs/.well-known/security.txt", __DIR__)

  setup do
    assert File.exists?(@published)
    {:ok, content: File.read!(@published)}
  end

  test "published file preserves the static fields from the source", %{content: content} do
    assert Regex.replace(~r/^Expires: .*\n/m, content, "") == File.read!(@source)
  end

  test "build expiry advances with the UTC build date" do
    template = File.read!(@source)

    assert SecurityTxt.with_expiry(template, ~D[2027-12-31]) ==
             template <> "Expires: 2028-12-30T00:00:00Z\n"

    assert SecurityTxt.with_expiry(template, ~D[2028-01-01]) ==
             template <> "Expires: 2028-12-31T00:00:00Z\n"
  end

  test "published file has the required RFC 9116 fields", %{content: content} do
    fields = parse_fields(content)

    assert fields["contact"] == ["mailto:daniel@kalyna.se"]

    assert fields["canonical"] == [
             "https://www.kalyna.se/.well-known/security.txt"
           ]

    assert fields["preferred-languages"] == ["sv, en"]
  end

  test "published expiry is a future UTC date no more than one year out", %{content: content} do
    assert [expires] = parse_fields(content)["expires"]
    assert String.ends_with?(expires, "Z")
    assert {:ok, expires_at, 0} = DateTime.from_iso8601(expires)
    assert DateTime.to_time(expires_at) == ~T[00:00:00]

    seconds_until_expiry = DateTime.diff(expires_at, DateTime.utc_now(), :second)
    assert seconds_until_expiry > 0
    assert seconds_until_expiry <= 365 * 24 * 60 * 60
  end

  defp parse_fields(content) do
    content
    |> String.split("\n")
    |> Enum.reject(&(String.trim(&1) == "" or String.starts_with?(&1, "#")))
    |> Enum.reduce(%{}, fn line, fields ->
      [name, value] = String.split(line, ":", parts: 2)

      Map.update(
        fields,
        String.downcase(String.trim(name)),
        [String.trim(value)],
        &(&1 ++ [String.trim(value)])
      )
    end)
  end
end
