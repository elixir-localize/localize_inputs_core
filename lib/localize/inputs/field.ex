defmodule Localize.Inputs.Field do
  @moduledoc """
  Resolves the name, id and value an input component renders.

  Every component in the Localize.Inputs family can be given its
  field in one of two ways:

  * **Form mode** — a `Phoenix.HTML.Form` as `:form` and a field
    as `:field`. The name, id and value come from the form field,
    as they do for Phoenix's own inputs.

  * **Name mode** — a `:name` string and, optionally, a `:value`
    and an `:id`. This is for inputs that belong to no changeset,
    such as a filter bar's `created_at_from` field.

  `resolve/1` answers the same shape for both, so a component
  renders either without caring which it was given. It never
  raises: assigns that give neither a form field nor a name
  resolve to a `nil` name and id, and the input renders unnamed.

  `suffixed_name/2` derives a companion name from a field name,
  such as `created_at_from` from `created_at`, keeping it inside
  the same form parameters when the name is nested
  (`filter[created_at_from]` from `filter[created_at]`).

  """

  @typedoc "The resolved name, id and value of an input."
  @type t :: %{
          name: String.t() | nil,
          id: String.t() | nil,
          value: term()
        }

  @doc """
  Resolves the name, id and value an input renders from a
  component's assigns.

  ### Arguments

  * `assigns` is the component's assigns map. The keys read are
    `:name`, `:id`, `:value`, `:form` and `:field`.

  ### Returns

  * A map with `:name`, `:id` and `:value`. A non-blank `:name`
    takes precedence over `:form` and `:field`. An explicit,
    non-`nil` `:value` takes precedence over the form field's
    value. An explicit `:id` takes precedence over the derived
    one; in name mode the id is derived from the name.

  ### Examples

      iex> Localize.Inputs.Field.resolve(%{name: "created_at_from", value: "2026-05-17"})
      %{name: "created_at_from", id: "created_at_from", value: "2026-05-17"}

      iex> Localize.Inputs.Field.resolve(%{name: "filter[created_at]"})
      %{name: "filter[created_at]", id: "filter_created_at", value: nil}

      iex> Localize.Inputs.Field.resolve(%{name: "q", id: "search"})
      %{name: "q", id: "search", value: nil}

      iex> Localize.Inputs.Field.resolve(%{})
      %{name: nil, id: nil, value: nil}

  """
  @spec resolve(map()) :: t()
  def resolve(assigns) when is_map(assigns) do
    name = Map.get(assigns, :name)

    if blank?(name) do
      from_form(assigns)
    else
      from_name(assigns, name)
    end
  end

  def resolve(_assigns) do
    %{name: nil, id: nil, value: nil}
  end

  @doc """
  Derives a companion name from a field name by appending a
  suffix to its last segment.

  ### Arguments

  * `name` is the field name, such as `"created_at"` or
    `"filter[created_at]"`.

  * `suffix` is the string to append, such as `"_from"`.

  ### Returns

  * The suffixed name. A bare name has the suffix appended; a
    nested name has it placed inside its last bracket, so the
    companion arrives in the same parameter map.

  * `nil` when `name` is `nil` or not a string.

  ### Examples

      iex> Localize.Inputs.Field.suffixed_name("created_at", "_from")
      "created_at_from"

      iex> Localize.Inputs.Field.suffixed_name("filter[created_at]", "_from")
      "filter[created_at_from]"

      iex> Localize.Inputs.Field.suffixed_name(nil, "_from")
      nil

  """
  @spec suffixed_name(String.t() | nil, String.t()) :: String.t() | nil
  def suffixed_name(name, suffix) when is_binary(name) and is_binary(suffix) do
    if String.ends_with?(name, "]") do
      String.slice(name, 0..-2//1) <> suffix <> "]"
    else
      name <> suffix
    end
  end

  def suffixed_name(_name, _suffix) do
    nil
  end

  @doc """
  Derives an HTML id from a field name.

  ### Arguments

  * `name` is the field name, such as `"filter[created_at]"`.

  ### Returns

  * The id: every run of characters other than ASCII letters,
    digits, `_` and `-` replaced by `_`, with leading and
    trailing `_` removed.

  * `nil` when `name` is `nil` or not a string.

  ### Examples

      iex> Localize.Inputs.Field.id_from_name("filter[created_at]")
      "filter_created_at"

      iex> Localize.Inputs.Field.id_from_name("created_at_from")
      "created_at_from"

  """
  @spec id_from_name(String.t() | nil) :: String.t() | nil
  def id_from_name(name) when is_binary(name) do
    name
    |> String.replace(~r/[^A-Za-z0-9_-]+/, "_")
    |> String.trim("_")
  end

  def id_from_name(_name) do
    nil
  end

  # `Phoenix.HTML.Form` implements `Access`, so `form[field]` is the
  # `Phoenix.HTML.FormField` with the field's name, id and value. The
  # struct is matched by name, so this package needs no dependency on
  # `phoenix_html`; anything else given as `:form` resolves as no form.
  defp from_form(%{form: %{__struct__: Phoenix.HTML.Form} = form, field: field} = assigns)
       when is_atom(field) or is_binary(field) do
    case Access.get(form, field) do
      %{name: name, id: id, value: value} ->
        %{
          name: name,
          id: explicit_id(assigns) || id,
          value: explicit_value(assigns, value)
        }

      _other ->
        %{name: nil, id: explicit_id(assigns), value: explicit_value(assigns, nil)}
    end
  end

  defp from_form(assigns) do
    %{name: nil, id: explicit_id(assigns), value: explicit_value(assigns, nil)}
  end

  defp from_name(assigns, name) do
    %{
      name: name,
      id: explicit_id(assigns) || id_from_name(name),
      value: explicit_value(assigns, nil)
    }
  end

  defp explicit_id(assigns) do
    id = Map.get(assigns, :id)

    if blank?(id) do
      nil
    else
      id
    end
  end

  defp explicit_value(assigns, fallback) do
    value = Map.get(assigns, :value)

    if is_nil(value) do
      fallback
    else
      value
    end
  end

  defp blank?(value) when is_binary(value) do
    String.trim(value) == ""
  end

  defp blank?(_value) do
    true
  end
end
