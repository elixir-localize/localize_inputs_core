# Localize.Inputs.Core

Shared base for the Localize.Inputs family of locale-aware Phoenix form-input libraries. You usually don't depend on it directly: install one of the input libraries, [`localize_number_inputs`](https://hex.pm/packages/localize_number_inputs) (`<.number_input>` and `<.unit_input>`) or [`localize_datetime_inputs`](https://hex.pm/packages/localize_datetime_inputs) (`<.date_input>`, `<.date_range_input>`, `<.date_range_picker>` and the `DatePickerLive` LiveComponent), and this package comes with it.

## Features

* **Validation errors** — [`Localize.Inputs.ValidationError`](https://hexdocs.pm/localize_inputs_core/Localize.Inputs.ValidationError.html), the structured exception every validator in the family returns, one `{kind, message}` entry per failing check.

* **Form mode and name mode** — [`Localize.Inputs.Field`](https://hexdocs.pm/localize_inputs_core/Localize.Inputs.Field.html) resolves the name, id and value an input renders from either a `Phoenix.HTML.Form` field or a bare `:name` and `:value`, so every input works inside or outside a changeset.

* **Locale resolution** — [`Localize.Inputs.Locale`](https://hexdocs.pm/localize_inputs_core/Localize.Inputs.Locale.html) validates a component's `:locale` once with `Localize.validate_locale/1`, falling back to `en` rather than raising on an unknown locale.

* **UI translations** — [`Localize.Inputs.Gettext`](https://hexdocs.pm/localize_inputs_core/Localize.Inputs.Gettext.html), the MF2 Gettext backend that hosts the family's button labels, ARIA labels and picker headings, translated into each component's `:locale` through `Localize.Inputs.Locale.with_gettext_locale/2`.

* **Theme tokens** — `priv/static/localize_inputs_core.css`, the `--li-*` CSS custom properties (light and dark mode), the `.sr-only` utility and the mobile-sheet `@keyframes`, shared by every input in the family.

## Supported Elixir and OTP versions

`localize_inputs_core` supports **Elixir 1.17** and later on **OTP 26** and later.

## Installation

```elixir
def deps do
  [
    {:localize_inputs_core, "~> 0.3"}
  ]
end
```

This is normally pulled in transitively by one of the input libraries.

## Quick start

A component resolves its field and its locale through this package:

```elixir
iex> Localize.Inputs.Field.resolve(%{name: "filter[created_at]", value: "2026-05-17"})
%{name: "filter[created_at]", id: "filter_created_at", value: "2026-05-17"}

iex> Localize.Inputs.Field.suffixed_name("filter[created_at]", "_from")
"filter[created_at_from]"

iex> Localize.Inputs.Locale.resolve("xx-ZZ").matched_locale_id
:en
```

## Theming

The token set lives in `priv/static/localize_inputs_core.css`. Override individual tokens in your own stylesheet to retint the whole input family:

```css
@import "../../deps/localize_inputs_core/priv/static/localize_inputs_core.css";

:root {
  --li-accent: #4f46e5;
  --li-radius: 0.5rem;
}
```

The defaults include a dark-mode block that applies under `@media (prefers-color-scheme: dark)` and under `[data-theme="dark"]`. Set `data-theme="light"` on `<html>` to force the light palette regardless of the operating system's preference.

## Documentation

* **API reference** — [`Localize.Inputs`](https://hexdocs.pm/localize_inputs_core/Localize.Inputs.html) describes the package and links every module.

* **Changelog** — [CHANGELOG](https://hexdocs.pm/localize_inputs_core/changelog.html).

The full documentation is on [HexDocs](https://hexdocs.pm/localize_inputs_core).

## License

Apache License 2.0; see [LICENSE.md](https://github.com/elixir-localize/localize_inputs_core/blob/v0.3.1/LICENSE.md).
