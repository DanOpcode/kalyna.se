defmodule Kalyna.TranslationsTest do
  use ExUnit.Case, async: true

  alias Kalyna.Translations

  test "both languages provide the same translation keys" do
    assert Enum.sort(Translations.keys("sv")) == Enum.sort(Translations.keys("en"))
  end

  test "missing translations raise instead of falling back" do
    for lang <- ["sv", "en"] do
      assert_raise KeyError, fn -> Translations.t(lang, :missing_translation) end
    end
  end
end
