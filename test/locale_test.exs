defmodule Localize.Inputs.LocaleTest do
  use ExUnit.Case, async: true

  alias Localize.Inputs.Locale

  doctest Localize.Inputs.Locale

  test "nil resolves to the current locale" do
    assert Locale.resolve(nil) == Localize.get_locale()
  end

  test "a language tag resolves to itself, validated" do
    {:ok, tag} = Localize.validate_locale("en-AU")
    assert Locale.resolve(tag) == tag
  end

  test "an atom and a string resolve to the same tag" do
    assert Locale.resolve(:"en-AU").resolved_locale_id ==
             Locale.resolve("en_AU").resolved_locale_id
  end

  test "bad input resolves to en rather than raising" do
    {:ok, en} = Localize.validate_locale(:en)

    for value <- ["", :"", "xx-ZZ", 12, %{}, [1], String.duplicate("a", 500)] do
      assert Locale.resolve(value) == en
    end
  end
end
