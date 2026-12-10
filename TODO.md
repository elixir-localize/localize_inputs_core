# TODO

Work on the shared base of the Localize.Inputs family. Items 32 and 33 come from the Mishka CMS review in `~/Development/localize/mishka-gaps.md`.

## Open

* [ ] **Labels follow no locale** — the components look their labels up through `Localize.Inputs.Gettext`, whose Gettext locale nothing in the family sets, so they render in English unless the host calls `Gettext.put_locale(Localize.Inputs.Gettext, ...)`, which no README mentions; the component's `:locale` is ignored for labels.

## Done

* [x] **Date component strings in the catalog** — the six date picker labels are in `priv/gettext` with translations for the 13 shipped locales, and the references name the sibling package files. 2026-12-10, v0.3.1.

* [x] **Shared locale resolution** — `Localize.Inputs.Locale.resolve/1` validates a component's `:locale` once, with `en` as the fallback; the date and number inputs use it. 2026-11-30, v0.3.0.

* [x] **Name and value mode** — bare `:name`, `:id` and `:value` in place of `:form` and `:field`, through `Localize.Inputs.Field` in `localize_inputs_core`. 2026-11-28, v0.3.0.
