defmodule MaximusWeb.SessionControllerTest do
  use MaximusWeb.ConnCase, async: true

  alias Maximus.Accounts

  setup do
    {:ok, user} =
      Accounts.register_user(%{
        name: "Maria Souza",
        email: "maria@ufv.br",
        registration: "123456",
        course: "Ciência da Computação",
        required_credits: 180,
        password: "segredo123"
      })

    %{user: user}
  end

  test "login com e-mail, /me e logout", %{conn: conn, user: user} do
    conn = post(conn, ~p"/api/login", %{login: "maria@ufv.br", password: "segredo123"})
    assert %{"data" => %{"id" => id, "name" => "Maria Souza"}} = json_response(conn, 200)
    assert id == user.id

    conn = get(recycle(conn), ~p"/api/me")
    assert %{"data" => %{"course" => "Ciência da Computação"}} = json_response(conn, 200)

    conn = delete(recycle(conn), ~p"/api/logout")
    assert response(conn, 204)

    conn = get(recycle(conn), ~p"/api/me")
    assert %{"errors" => %{"detail" => "É necessário fazer login"}} = json_response(conn, 401)
  end

  test "login com matrícula", %{conn: conn} do
    conn = post(conn, ~p"/api/login", %{login: "123456", password: "segredo123"})
    assert json_response(conn, 200)["data"]["email"] == "maria@ufv.br"
  end

  test "senha errada devolve 401", %{conn: conn} do
    conn = post(conn, ~p"/api/login", %{login: "maria@ufv.br", password: "errada"})
    assert %{"errors" => %{"detail" => _}} = json_response(conn, 401)
  end

  test "rota protegida sem login devolve 401", %{conn: conn} do
    assert json_response(get(conn, ~p"/api/me"), 401)
  end

  test "cadastro inválido traz erros por campo" do
    assert {:error, changeset} =
             Accounts.register_user(%{email: "maria@ufv.br", password: "123"})

    errors = MaximusWeb.ErrorJSON.render("changeset.json", %{changeset: changeset}).errors
    assert "deve ter pelo menos 6 caracteres" in errors.password
    assert errors.name
  end

  test "front estático é servido pelo Phoenix", %{conn: conn} do
    assert html_response(get(conn, "/pages/login.html"), 200) =~ "Entrar"
    assert redirected_to(get(build_conn(), "/")) == "/pages/schedule.html"
  end
end
