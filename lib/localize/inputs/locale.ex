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

  """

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

  defp fallback do
    case Localize.validate_locale(:en) do
      {:ok, language_tag} -> language_tag
      {:error, _exception} -> nil
    end
  end
end
