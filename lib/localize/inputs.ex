defmodule Localize.Inputs do
  @moduledoc """
  Shared base for the Localize.Inputs family of locale-aware
  form input libraries:

  * [`localize_number_inputs`](https://hex.pm/packages/localize_number_inputs)
    — `Localize.Inputs.Number.Components.number_input/1` and
    `unit_input/1`, with their parser, validator and Ecto
    changeset helpers.

  * [`localize_datetime_inputs`](https://hex.pm/packages/localize_datetime_inputs)
    — `Localize.Inputs.Date.Components` (date, date range and
    popup calendar inputs) and the `DatePickerLive` LiveComponent,
    with their parser and validator. Depends on `calendrical` for
    calendar arithmetic.

  This `localize_inputs_core` package ships the parts both of
  them use:

  * `Localize.Inputs.ValidationError` — the validation error
    exception every validator returns.

  * `Localize.Inputs.Field` — resolves the name, id and value
    an input renders from either a form field or a bare name
    and value, so every component supports both modes the same
    way.

  * `Localize.Inputs.Locale` — validates a component's
    `:locale` once, falling back to `en`, so every lookup,
    format and hook attribute takes the validated tag.

  * `Localize.Inputs.Gettext` — the Localize-interpolated
    Gettext backend used for the libraries' UI strings (button
    labels, ARIA labels, picker headings).

  * `priv/static/localize_inputs_core.css` — the `--li-*` CSS
    custom property tokens with light- and dark-mode defaults.
    The sibling libraries reference the same tokens, so a single
    theme override in the host application retints every
    Localize input.

  No HEEx components, parsers or JavaScript hooks live here.
  Each sibling library carries its own.

  """
end
