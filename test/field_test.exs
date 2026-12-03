defmodule Localize.Inputs.FieldTest do
  use ExUnit.Case, async: true

  alias Localize.Inputs.Field

  doctest Localize.Inputs.Field

  describe "resolve/1 in form mode" do
    test "takes name, id and value from the form field" do
      form = form_with(%{"starts_on" => "2026-05-17"})

      assert Field.resolve(%{form: form, field: :starts_on}) ==
               %{name: "event[starts_on]", id: "event_starts_on", value: "2026-05-17"}
    end

    test "an explicit value and id take precedence" do
      form = form_with(%{"starts_on" => "2026-05-17"})

      assert Field.resolve(%{form: form, field: :starts_on, value: "2026-01-01", id: "x"}) ==
               %{name: "event[starts_on]", id: "x", value: "2026-01-01"}
    end

    test "a name takes precedence over form and field" do
      form = form_with(%{})

      assert %{name: "q", id: "q"} = Field.resolve(%{form: form, field: :starts_on, name: "q"})
    end
  end

  describe "resolve/1 with bad input" do
    test "neither form nor name resolves to an unnamed input" do
      assert Field.resolve(%{value: 3}) == %{name: nil, id: nil, value: 3}
    end

    test "a blank name falls back to the form" do
      assert %{name: nil} = Field.resolve(%{name: "  "})
    end

    test "a form that is not a Phoenix.HTML.Form resolves as no form" do
      assert %{name: nil} = Field.resolve(%{form: %{}, field: :x})
      assert %{name: nil} = Field.resolve(%{form: "form", field: :x})
    end

    test "a field that is neither atom nor string resolves as no form" do
      assert %{name: nil} = Field.resolve(%{form: form_with(%{}), field: 1})
    end

    test "a non-string name or id is ignored" do
      assert %{name: nil, id: nil} = Field.resolve(%{name: :q, id: 7})
    end

    test "a non-map is tolerated" do
      assert Field.resolve(nil) == %{name: nil, id: nil, value: nil}
    end
  end

  describe "suffixed_name/2 and id_from_name/1" do
    test "deeply nested names keep the suffix inside the last bracket" do
      assert Field.suffixed_name("a[b][c]", "_iso") == "a[b][c_iso]"
    end

    test "non-string names answer nil" do
      assert is_nil(Field.suffixed_name(:a, "_x"))
      assert is_nil(Field.id_from_name(nil))
    end

    test "ids replace every unsafe run" do
      assert Field.id_from_name("a[b][c d]") == "a_b_c_d"
    end
  end

  defp form_with(data) do
    Phoenix.HTML.FormData.to_form(data, as: :event)
  end
end
