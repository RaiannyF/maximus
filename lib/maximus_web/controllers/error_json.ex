defmodule MaximusWeb.ErrorJSON do
  @moduledoc """
  Formato padrão de erro da API:

      {"errors": {"detail": "mensagem"}}             # 401, 403, 404, 500...
      {"errors": {"campo": ["mensagem", ...]}}       # 422 (validação)
  """

  @messages %{
    "400" => "Requisição inválida",
    "401" => "É necessário fazer login",
    "403" => "Você não tem permissão para esta ação",
    "404" => "Recurso não encontrado",
    "422" => "Dados inválidos",
    "500" => "Erro interno do servidor"
  }

  def render("changeset.json", %{changeset: changeset}) do
    %{errors: Ecto.Changeset.traverse_errors(changeset, &translate_error/1)}
  end

  def render("message.json", %{message: message}) do
    %{errors: %{detail: message}}
  end

  def render(template, _assigns) do
    code = String.replace_suffix(template, ".json", "")

    %{
      errors: %{
        detail:
          Map.get(@messages, code) || Phoenix.Controller.status_message_from_template(template)
      }
    }
  end

  defp translate_error({msg, opts}) do
    Enum.reduce(opts, msg, fn {key, value}, acc ->
      String.replace(acc, "%{#{key}}", fn _ -> to_string(value) end)
    end)
  end
end
