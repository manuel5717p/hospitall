<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Hospital — Acceso Médico</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet"/>
    <style>
        body { background: #f0f4f8; }
        .login-card {
            max-width: 420px;
            border: none;
            border-radius: 16px;
            box-shadow: 0 8px 32px rgba(0,0,0,.12);
        }
        .brand-bar {
            background: #0d6efd;
            border-radius: 16px 16px 0 0;
            padding: 2rem;
            text-align: center;
            color: white;
        }
        .brand-bar i { font-size: 2.5rem; }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center min-vh-100">
<div class="card login-card w-100 mx-3">
    <div class="brand-bar">
        <i class="bi bi-hospital"></i>
        <h4 class="mt-2 mb-0 fw-bold">Sistema Hospitalario</h4>
        <small class="opacity-75">Acceso exclusivo para médicos</small>
    </div>
    <div class="card-body p-4">
        <%-- Alerta de error --%>
        <% String error = (String) request.getAttribute("error");
           if (error != null && !error.isEmpty()) { %>
        <div class="alert alert-danger d-flex align-items-center gap-2" role="alert">
            <i class="bi bi-exclamation-triangle-fill"></i>
            <%= error %>
        </div>
        <% } %>

        <form method="post" action="<%= request.getContextPath() %>/login" novalidate>
            <div class="mb-3">
                <label for="usuario" class="form-label fw-semibold">Usuario</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-person"></i></span>
                    <input type="text" id="usuario" name="usuario"
                           class="form-control" placeholder="Ingrese su usuario"
                           required autocomplete="username"/>
                </div>
            </div>
            <div class="mb-4">
                <label for="clave" class="form-label fw-semibold">Contraseña</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-lock"></i></span>
                    <input type="password" id="clave" name="clave"
                           class="form-control" placeholder="Ingrese su contraseña"
                           required autocomplete="current-password"/>
                </div>
            </div>
            <button type="submit" class="btn btn-primary w-100 py-2 fw-semibold">
                <i class="bi bi-box-arrow-in-right me-1"></i> Ingresar
            </button>
        </form>
    </div>
    <div class="card-footer text-center text-muted small py-3">
        Sistema de Gestión Médica Interna
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
