# TODO

Work on the shared base of the Localize.Inputs family. Items 32 and 33 come from the Mishka CMS review in `~/Development/localize/mishka-gaps.md`.

## Done

* [x] **Shared locale resolution** — `Localize.Inputs.Locale.resolve/1` validates a component's `:locale` once, with `en` as the fallback; the date and number inputs use it. 2026-11-30, unreleased.

* [x] **Name and value mode** — bare `:name`, `:id` and `:value` in place of `:form` and `:field`, through `Localize.Inputs.Field` in `localize_inputs_core`. 2026-11-28, unreleased.
