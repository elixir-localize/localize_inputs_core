# Changelog

## [v0.3.1] — 2026-12-10

### Added

* A `package.json`, shipped in the Hex package, whose `style` entry names the theme stylesheet, matching the other input libraries.

* Translations of the six date picker labels of `localize_datetime_inputs` ("Open calendar" to "Close calendar") in the 13 shipped locales.

* `Localize.Inputs.Locale.with_gettext_locale/2` — runs a function with `Localize.Inputs.Gettext` in the Gettext locale nearest a component's `:locale`, so the family's labels follow the component rather than the process's Gettext locale.

## [v0.3.0] — 2026-12-07

### Added

* `Localize.Inputs.Field` — resolves an input's name, id and value from either `:form` and `:field` or a bare `:name` and `:value`, so the input components work outside a changeset. `suffixed_name/2` derives companion names such as `created_at_from`.

* `Localize.Inputs.Locale.resolve/1` — validates a component's `:locale` once with `Localize.validate_locale/1`, resolving `nil` to the current locale and an invalid locale to `en`.

### Changed

* Requires `localize ~> 1.12`.

### Fixed

* `Localize.Inputs.ValidationError` documents the validators that return it; it named modules that do not exist.

## [v0.2.0] — 2026-07-31

### Changed

* Requires `localize ~> 1.0`. The previous requirement of `~> 0.37` excluded Localize 1.0.

## [v0.1.0] — 2026-05-17

Extracted from `localize_inputs` 0.3 as the shared base for the split. Carries:

* `Localize.Inputs.ValidationError` — structured exception every validator returns.

* `Localize.Inputs.Gettext` — Localize-interpolated Gettext backend hosting UI translations.

* `priv/static/localize_inputs_core.css` — the `--li-*` CSS variable tokens (light + dark mode defaults), the `.sr-only` utility, and the mobile-sheet `@keyframes`.

No HEEx components, parsers, or JS hooks live here — they are in the sibling input libraries.
