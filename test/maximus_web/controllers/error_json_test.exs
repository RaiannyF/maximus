defmodule MaximusWeb.ErrorJSONTest do
  use MaximusWeb.ConnCase, async: true

  test "renders 404" do
    assert MaximusWeb.ErrorJSON.render("404.json", %{}) ==
             %{errors: %{detail: "Recurso não encontrado"}}
  end

  test "renders 500" do
    assert MaximusWeb.ErrorJSON.render("500.json", %{}) ==
             %{errors: %{detail: "Erro interno do servidor"}}
  end
end
