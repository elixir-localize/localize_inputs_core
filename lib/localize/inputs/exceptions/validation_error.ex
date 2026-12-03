defmodule Localize.Inputs.ValidationError do
  @moduledoc """
  The structured exception every Localize.Inputs validator
  returns when one or more business-rule checks fail (bounds,
  precision, required).

  It wraps a list of `{kind, message}` entries, one per failing
  check. `Localize.Inputs.Number.Validator.validate_number/2`
  in `localize_number_inputs` and
  `Localize.Inputs.Date.Validator.validate_date/2` in
  `localize_datetime_inputs` return it.
  `Localize.Inputs.Number.Changeset.validate_number/3` unpacks
  the list into `Ecto.Changeset` errors with `validation: kind`
  metadata.

  ### Examples

      iex> error = Localize.Inputs.ValidationError.exception(errors: [{:min, "must be at least 1"}])
      iex> Exception.message(error)
      "min: must be at least 1"

  """

  @typedoc "A single failed check: `{kind, message}`."
  @type entry :: {atom(), String.t()}

  defexception errors: []

  @type t :: %__MODULE__{errors: [entry()]}

  @impl true
  def exception(bindings) when is_list(bindings) do
    case Keyword.fetch(bindings, :errors) do
      {:ok, errors} -> struct!(__MODULE__, errors: errors)
      :error -> struct!(__MODULE__, bindings)
    end
  end

  @impl true
  def message(%__MODULE__{errors: []}) do
    "validation failed"
  end

  def message(%__MODULE__{errors: errors}) do
    Enum.map_join(errors, "; ", fn {kind, message} -> "#{kind}: #{message}" end)
  end
end
