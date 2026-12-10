defmodule ImpostorWeb.ErrorJSONTest do
  use ImpostorWeb.ConnCase, async: true

  test "renders 404" do
    assert ImpostorWeb.ErrorJSON.render("404.json", %{}) == %{errors: %{detail: "Not Found"}}
  end

  test "renders 500" do
    assert ImpostorWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Internal Server Error"}}
  end
end
