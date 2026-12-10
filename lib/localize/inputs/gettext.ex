if Code.ensure_loaded?(Gettext.Backend) do
  defmodule Localize.Inputs.Gettext do
    @moduledoc """
    Gettext backend for the Localize.Inputs family's UI strings.

    `localize_number_inputs` and `localize_datetime_inputs` look
    their button labels, ARIA labels and picker headings up
    through this backend with the `~t` sigil
    (`use Localize.Message.Sigils, backend: Localize.Inputs.Gettext`).
    The catalog lives in this package's `priv/gettext/`.

    A component looks its labels up inside
    `Localize.Inputs.Locale.with_gettext_locale/2`, so they are
    translated into the component's `:locale` whatever Gettext
    locale the process holds; a host need not set this backend's
    locale.

    The backend is defined only when the host project depends on
    `:gettext`, and so are the sibling libraries' components,
    which need it.

    It uses `Localize.Gettext.Interpolation`, so every message is
    MF2 (MessageFormat 2): placeholders, plural and select
    selectors, and inline markup are formatted in the current
    Localize locale, as in the rest of the Localize ecosystem.

    """
    use Gettext.Backend,
      otp_app: :localize_inputs_core,
      interpolation: Localize.Gettext.Interpolation
  end
end
