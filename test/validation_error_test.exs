defmodule Localize.Inputs.ValidationErrorTest do
  use ExUnit.Case, async: true

  alias Localize.Inputs.ValidationError

  doctest Localize.Inputs.ValidationError

  test "carries the errors keyword list" do
    error = ValidationError.exception(errors: [{:min, "too small"}])
    assert %ValidationError{errors: [{:min, "too small"}]} = error
  end

  test "its message joins every entry" do
    error = ValidationError.exception(errors: [{:min, "too small"}, {:decimals, "too precise"}])
    assert Exception.message(error) == "min: too small; decimals: too precise"
  end

  test "with no entries it has a generic message" do
    assert Exception.message(ValidationError.exception([])) == "validation failed"
  end
end
