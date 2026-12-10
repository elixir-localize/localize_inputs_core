# TODO

Work on the shared base of the Localize.Inputs family. Items 32 and 33 come from the Mishka CMS review in `~/Development/localize/mishka-gaps.md`.

## Done

* [x] **Labels follow the component's locale** — `Localize.Inputs.Locale.with_gettext_locale/2`; the date and unit pickers look their labels up in their resolved `:locale`, where before they were English unless the host set the backend's locale. 2026-12-10, v0.3.1.


* [x] **Date component strings in the catalog** — the six date picker labels are in `priv/gettext` with translations for the 13 shipped locales, and the references name the sibling package files. 2026-12-10, v0.3.1.

* [x] **Shared locale resolution** — `Localize.Inputs.Locale.resolve/1` validates a component's `:locale` once, with `en` as the fallback; the date and number inputs use it. 2026-11-30, v0.3.0.

* [x] **Name and value mode** — bare `:name`, `:id` and `:value` in place of `:form` and `:field`, through `Localize.Inputs.Field` in `localize_inputs_core`. 2026-11-28, v0.3.0.
