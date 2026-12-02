/**
 * Comunicação com o back-end (Phoenix).
 *
 * Uso:
 *   const { data } = await api("/api/courses?q=INF");
 *   await api("/api/enrollments", { method: "POST", body: { section_id: 3 } });
 *
 * - Envia e recebe JSON e mantém o cookie de sessão.
 * - 401 redireciona para a tela de login.
 * - Outros erros lançam ApiError com status, mensagem e erros por campo.
 */

const LOGIN_PAGE = "/pages/login.html";

class ApiError extends Error {
    constructor(status, message, errors) {
        super(message);
        this.status = status;
        this.errors = errors || {};
    }
}

async function api(path, { method = "GET", body, redirectOn401 = true } = {}) {
    const options = {
        method,
        credentials: "same-origin",
        headers: { Accept: "application/json" }
    };

    if (body !== undefined) {
        options.headers["Content-Type"] = "application/json";
        options.body = JSON.stringify(body);
    }

    let response;

    try {
        response = await fetch(path, options);
    } catch (error) {
        throw new ApiError(0, "Não foi possível conectar ao servidor.");
    }

    if (response.status === 204) return null;

    const payload = await response.json().catch(() => null);

    if (response.ok) return payload;

    if (response.status === 401 && redirectOn401) {
        window.location.href = LOGIN_PAGE;
    }

    throw new ApiError(response.status, errorMessage(payload), payload?.errors);
}

function errorMessage(payload) {
    const errors = payload?.errors;

    if (!errors) return "Erro inesperado. Tente novamente.";
    if (errors.detail) return errors.detail;

    const [field, messages] = Object.entries(errors)[0];
    const message = Array.isArray(messages) ? messages[0] : messages;

    return field === "base" ? message : `${field}: ${message}`;
}

function showError(error) {
    alert(error instanceof ApiError ? error.message : "Erro inesperado. Tente novamente.");
}
