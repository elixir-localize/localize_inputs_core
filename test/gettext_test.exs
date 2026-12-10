defmodule Localize.Inputs.GettextTest do
  use ExUnit.Case, async: true

  @catalog Application.app_dir(:localize_inputs_core, "priv/gettext")

  defp translate(locale, msgid) do
    {:ok, gettext_locale} = Localize.Locale.gettext_locale_id(locale, Localize.Inputs.Gettext)

    Gettext.with_locale(Localize.Inputs.Gettext, gettext_locale, fn ->
      Gettext.dgettext(Localize.Inputs.Gettext, "default", msgid)
    end)
  end

  defp msgids do
    ~r/^msgid "(.+)"$/m
    |> Regex.scan(File.read!(Path.join(@catalog, "default.pot")), capture: :all_but_first)
    |> List.flatten()
  end

  defp shipped_locales do
    @catalog
    |> File.ls!()
    |> Enum.filter(&File.dir?(Path.join(@catalog, &1)))
    |> Enum.reject(&(&1 == "en"))
  end

  test "the backend module is defined" do
    assert Code.ensure_loaded?(Localize.Inputs.Gettext)
  end

  test "serves the shipped translations" do
    assert translate(:fr, "No matches") == "Aucun résultat"
  end

  test "serves the date picker labels" do
    assert translate(:de, "Open calendar") == "Kalender öffnen"
    assert translate(:ja, "Next month") == "次の月"
  end

  test "every message is translated in every shipped locale" do
    for locale <- shipped_locales(), msgid <- msgids() do
      refute translate(locale, msgid) == msgid,
             "#{locale} has no translation of #{inspect(msgid)}"
    end
  end
end
