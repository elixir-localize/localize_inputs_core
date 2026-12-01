# Changelog

## [v0.3.0] — Unreleased

### Added

* `Localize.Inputs.Field` — resolves an input's name, id and value from either `:form` and `:field` or a bare `:name` and `:value`, so the input components work outside a changeset. `suffixed_name/2` derives companion names such as `created_at_from`.

* `Localize.Inputs.Locale.resolve/1` — validates a component's `:locale` once with `Localize.validate_locale/1`, resolving `nil` to the current locale and an invalid locale to `en`.

### Changed

* Requires `localize ~> 1.12`.

## [v0.2.0] — 2026-07-31

### Changed

* Requires `localize ~> 1.0`. The previous requirement of `~> 0.37` excluded Localize 1.0.

## [v0.1.0] — initial release

Extracted from `localize_inputs` 0.3 as the shared base for the split. Carries:

* `Localize.Inputs.ValidationError` — structured exception every validator returns.
* `Localize.Inputs.Gettext` — Localize-interpolated Gettext backend hosting UI translations.
* `priv/static/localize_inputs_core.css` — the `--li-*` CSS variable tokens (light + dark mode defaults), the `.sr-only` utility, and the mobile-sheet `@keyframes`.

No HEEx components, parsers, or JS hooks live here — they're in the sibling input libraries.
