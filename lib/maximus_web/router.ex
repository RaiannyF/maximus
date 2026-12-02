defmodule MaximusWeb.Router do
  use MaximusWeb, :router

  import MaximusWeb.Plugs.Auth

  pipeline :api do
    plug :accepts, ["json"]
    plug :fetch_session
    plug :fetch_current_user
  end

  pipeline :authenticated do
    plug :require_auth
  end

  scope "/", MaximusWeb do
    get "/", PageController, :index
  end

  # Rotas públicas
  scope "/api", MaximusWeb do
    pipe_through :api

    post "/login", SessionController, :create
    delete "/logout", SessionController, :delete
  end

  # Rotas que exigem login (conn.assigns.current_user disponível)
  scope "/api", MaximusWeb do
    pipe_through [:api, :authenticated]

    get "/me", SessionController, :show

    # Pessoa A: eventos do calendário e professores
    # get "/events", EventController, :index
    # get "/professors", ProfessorController, :index
    # get "/professors/:id", ProfessorController, :show

    # Pessoa B: disciplinas
    # get "/courses", CourseController, :index
    # get "/courses/:code", CourseController, :show

    # Pessoa C: matrícula, horário e histórico
    # get "/me/schedule", ScheduleController, :show
    # get "/me/academic-record", AcademicRecordController, :show
    # post "/enrollments", EnrollmentController, :create
    # put "/enrollments/:id", EnrollmentController, :update
    # delete "/enrollments/:id", EnrollmentController, :delete
  end
end
