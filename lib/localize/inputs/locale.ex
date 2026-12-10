defmodule Localize.Inputs.Locale do
  @moduledoc """
  Resolves the locale an input component renders in.

  A component's `:locale` may be a string, an atom or a
  `t:Localize.LanguageTag.t/0`, or `nil` for the current
  locale. `resolve/1` validates it once with
  `Localize.validate_locale/1`, so every lookup, format and
  attribute after it takes the validated tag rather than the
  caller's text. A POSIX name such as `"pt_BR"` resolves to
  `pt-BR`, and the hooks are given the tag, never `pt_BR`.

  Components must not raise on an unknown locale, so an
  invalid one resolves to `en`.

  `with_gettext_locale/2` runs a component's label lookups in
  the same locale, so the labels follow the component's
  `:locale` rather than whatever Gettext locale the process
  happens to hold.

  """

  @label_backend Localize.Inputs.Gettext

  # The catalog's msgids are English, so English is the locale
  # to fall back to.
  @fallback_gettext_locale "en"

  @doc """
  Resolves a component's `:locale` to a validated language tag.

  ### Arguments

  * `locale` is a locale identifier string, an atom, a
    `t:Localize.LanguageTag.t/0`, or `nil`.

  ### Returns

  * The validated `t:Localize.LanguageTag.t/0`. `nil` resolves
    to `Localize.get_locale/0`, and a locale that does not
    validate resolves to `en`, or

  * `nil` when even `en` does not validate, which means a
    broken Localize installation; components then render
    without locale data rather than raise.

  ### Examples

      iex> language_tag = Localize.Inputs.Locale.resolve("pt_BR")
      iex> Localize.LanguageTag.to_string(language_tag)
      "pt-BR"
      iex> language_tag.matched_locale_id
      :pt

      iex> Localize.Inputs.Locale.resolve("xx-ZZ").matched_locale_id
      :en

  """
  @spec resolve(Localize.LanguageTag.t() | String.t() | atom() | nil) ::
          Localize.LanguageTag.t() | nil
  def resolve(nil) do
    Localize.get_locale()
  end

  def resolve(locale) do
    case Localize.validate_locale(locale) do
      {:ok, language_tag} -> language_tag
      {:error, _exception} -> fallback()
    end
  end

  @doc """
  Runs a function with the family's Gettext backend set to a
  component's locale.

  The input components look their button labels, ARIA labels and
  picker headings up through `Localize.Inputs.Gettext` with the
  `~t` sigil. Called inside this function, those lookups are
  translated into the Gettext locale nearest the component's
  locale, and the backend's previous locale is restored
  afterwards. Look the labels up eagerly inside the function,
  before the template is built: a HEEx template evaluates its
  expressions later, when it is rendered.

  ### Arguments

  * `locale` is anything `resolve/1` accepts: a validated
    `t:Localize.LanguageTag.t/0`, which is used as it stands, a
    locale identifier string, an atom, or `nil` for the current
    locale.

  * `function` is a function of no arguments.

  ### Returns

  * The function's return value. A locale for which the catalog
    has no translations runs the function in English.

  ### Example

      iex> Localize.Inputs.Locale.with_gettext_locale("de-CH", fn ->
      ...>   Gettext.dgettext(Localize.Inputs.Gettext, "default", "Next month")
      ...> end)
      "Nächster Monat"

  """
  @spec with_gettext_locale(Localize.LanguageTag.t() | String.t() | atom() | nil, (-> result)) ::
          result
        when result: term()
  def with_gettext_locale(locale, function) when is_function(function, 0) do
    gettext_locale =
      locale
      |> resolve()
      |> gettext_locale()

    Gettext.with_locale(@label_backend, gettext_locale, function)
  end

  defp gettext_locale(nil) do
    @fallback_gettext_locale
  end

  defp gettext_locale(language_tag) do
    case Localize.Locale.gettext_locale_id(language_tag, @label_backend) do
      {:ok, gettext_locale} -> gettext_locale
      {:error, _exception} -> @fallback_gettext_locale
    end
  end

  defp fallback do
    case Localize.validate_locale(:en) do
      {:ok, language_tag} -> language_tag
      {:error, _exception} -> nil
    end
  end
end
