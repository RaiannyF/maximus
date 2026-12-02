# MAXIMUS

**Plataforma web para organização e acompanhamento da vida acadêmica dos estudantes da Universidade Federal de Viçosa (UFV).**

## Sobre o projeto

O MAXIMUS UFV é um projeto de interface web inspirado no sistema acadêmico Sapiens da UFV. A proposta é reunir informações acadêmicas em um só lugar, oferecendo ferramentas para auxiliar os estudantes na organização dos horários, no acompanhamento das disciplinas e no planejamento da graduação.

## Funcionalidades

- **Horário de aulas:** visualização semanal dos horários das disciplinas.
- **Disciplinas:** consulta de informações como ementas, créditos, carga horária, pré-requisitos e turmas.
- **Professores:** área destinada à consulta de informações dos professores.
- **Acerto de matrícula:** interface para auxiliar na organização de disciplinas e turmas durante o período de matrícula.
- **Histórico acadêmico:** acompanhamento do progresso acadêmico e das disciplinas concluídas, em andamento e pendentes.
- **Calendário:** visualização mensal de datas e eventos acadêmicos.

## Tecnologias

- **Front-end:** HTML5, CSS3 e JavaScript (servidos como arquivos estáticos pelo Phoenix)
- **Back-end:** Elixir + Phoenix (API JSON)
- **Banco de dados:** PostgreSQL (via Ecto)
- **Autenticação:** sessão por cookie com senha criptografada (bcrypt)

## Pré-requisitos

- Elixir 1.15+ e Erlang/OTP 26+
- PostgreSQL 14+ rodando em `localhost:5432` com usuário `postgres` e senha `postgres`

No macOS (Homebrew):

```bash
brew install elixir postgresql@16
brew services start postgresql@16
createuser -s postgres
psql -d postgres -c "ALTER USER postgres PASSWORD 'postgres';"
```

No Linux (Debian/Ubuntu):

```bash
sudo apt install elixir erlang-dev postgresql
sudo -u postgres psql -c "ALTER USER postgres PASSWORD 'postgres';"
```

> Para usar outro usuário/senha do banco, altere `config/dev.exs` e `config/test.exs`.

## Instalação e execução

```bash
git clone <url-do-repositorio>
cd maximus
mix setup          # instala dependências, cria o banco, roda migrations e seeds
mix phx.server     # inicia o servidor
```

Acesse **http://localhost:4000** e entre com o usuário de teste:

| Login | Senha |
|---|---|
| `aluno@ufv.br` (ou matrícula `100001`) | `123456` |

Outros comandos úteis:

```bash
mix ecto.reset     # apaga e recria o banco com os seeds
mix test           # roda os testes
```

## Estrutura do projeto

```
lib/maximus/            regras de negócio e acesso ao banco (contextos Ecto)
  accounts/             usuários e autenticação
  catalog/              disciplinas, professores, turmas e horários
  academic/             matrículas e histórico
  agenda/               eventos do calendário
lib/maximus_web/        camada web (router, controllers, plugs)
priv/repo/              migrations e seeds
priv/static/            front-end (pages, css, js, components)
test/                   testes automatizados
```

## API

Todas as rotas retornam JSON. Sucesso: `{"data": ...}`. Erro: `{"errors": {...}}`.

| Método | Rota | Descrição | Login |
|---|---|---|---|
| POST | `/api/login` | Entra com `{login, password}` (e-mail ou matrícula) | não |
| DELETE | `/api/logout` | Sai da conta | não |
| GET | `/api/me` | Dados do aluno logado | sim |

Códigos de erro: `401` sem login, `403` sem permissão, `404` não encontrado, `422` dados inválidos.
