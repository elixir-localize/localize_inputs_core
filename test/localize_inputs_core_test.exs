defmodule Localize.InputsCoreTest do
  use ExUnit.Case, async: true

  alias Localize.Inputs.ValidationError

  doctest Localize.Inputs.ValidationError
  doctest_file("README.md")

  test "ValidationError exception carries errors keyword list" do
    error = ValidationError.exception(errors: [{:min, "too small"}])
    assert %ValidationError{errors: [{:min, "too small"}]} = error
  end

  test "ValidationError message joins every entry" do
    error = ValidationError.exception(errors: [{:min, "too small"}, {:decimals, "too precise"}])
    assert Exception.message(error) == "min: too small; decimals: too precise"
  end

  test "ValidationError with no entries has a generic message" do
    assert Exception.message(ValidationError.exception([])) == "validation failed"
  end

  test "Gettext backend module is defined" do
    assert Code.ensure_loaded?(Localize.Inputs.Gettext)
  end

  test "Gettext backend serves the shipped translations" do
    {:ok, gettext_locale} = Localize.Locale.gettext_locale_id(:fr, Localize.Inputs.Gettext)

    translation =
      Gettext.with_locale(Localize.Inputs.Gettext, gettext_locale, fn ->
        Gettext.dgettext(Localize.Inputs.Gettext, "default", "No matches")
      end)

    assert translation == "Aucun résultat"
  end
end
