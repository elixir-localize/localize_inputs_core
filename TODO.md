# TODO

Work on the shared base of the Localize.Inputs family. Items 32 and 33 come from the Mishka CMS review in `~/Development/localize/mishka-gaps.md`.

## Open

* [ ] **Date component strings in the catalog** — the six `~t` strings of `localize_datetime_inputs` ("Open calendar", "Choose date", "Choose date range", "Previous month", "Next month", "Close calendar") are not in `priv/gettext`, so they render in English in every locale; add them with translations for the 14 shipped locales, and refresh the `.pot` references, which still name `lib/localize/inputs/components.ex` from before the split.

## Done

* [x] **Shared locale resolution** — `Localize.Inputs.Locale.resolve/1` validates a component's `:locale` once, with `en` as the fallback; the date and number inputs use it. 2026-11-30, unreleased.

* [x] **Name and value mode** — bare `:name`, `:id` and `:value` in place of `:form` and `:field`, through `Localize.Inputs.Field` in `localize_inputs_core`. 2026-11-28, unreleased.
