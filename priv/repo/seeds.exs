# Dados iniciais do banco.
#
#     mix run priv/repo/seeds.exs
#
# Também é executado por `mix ecto.setup` e `mix ecto.reset`.
# O script pode ser executado mais de uma vez sem duplicar registros.

alias Maximus.Repo
alias Maximus.Accounts
alias Maximus.Accounts.User

# Aluno de teste — login: aluno@ufv.br (ou 100001) / senha: 123456
unless Repo.get_by(User, email: "aluno@ufv.br") do
  {:ok, _} =
    Accounts.register_user(%{
      name: "Aluno Teste",
      email: "aluno@ufv.br",
      registration: "100001",
      course: "Ciência da Computação",
      required_credits: 180,
      password: "123456"
    })
end

# Professores, disciplinas, turmas, horários, matrículas e eventos: a completar.
