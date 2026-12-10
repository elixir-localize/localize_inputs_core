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

  describe "with_gettext_locale/2" do
    defp next_month do
      Gettext.dgettext(Localize.Inputs.Gettext, "default", "Next month")
    end

    test "translates into the component's locale" do
      assert Locale.with_gettext_locale(:fr, &next_month/0) == "Mois suivant"
      assert Locale.with_gettext_locale(Locale.resolve("ja"), &next_month/0) == "次の月"
    end

    test "a regional locale uses its language's catalog" do
      assert Locale.with_gettext_locale("pt-BR", &next_month/0) == "Mês seguinte"
    end

    test "nil follows the current Localize locale" do
      Localize.put_locale(:de)
      assert Locale.with_gettext_locale(nil, &next_month/0) == "Nächster Monat"
    end

    test "a locale without a catalog, or bad input, gives English" do
      for value <- [:ko, "xx-ZZ", "", :"", 12, %{}] do
        assert Locale.with_gettext_locale(value, &next_month/0) == "Next month"
      end
    end

    test "restores the backend's locale afterwards" do
      Gettext.put_locale(Localize.Inputs.Gettext, "sv")
      Locale.with_gettext_locale(:fr, &next_month/0)
      assert Gettext.get_locale(Localize.Inputs.Gettext) == "sv"
    end
  end
end
