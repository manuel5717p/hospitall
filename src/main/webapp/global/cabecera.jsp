<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.hospital.model.entity.Doctor" %>
<%
    Doctor doctorNav = (Doctor) session.getAttribute("doctorLogueado");
    String ctx = request.getContextPath();
    String uri = request.getRequestURI();
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title><%= application.getInitParameter("appTitle") != null
        ? application.getInitParameter("appTitle") : "Hospital" %></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet"/>
    <style>
        body { background: #f8f9fa; }
        .navbar-brand i { font-size: 1.4rem; }
        .nav-link.active { font-weight: 600; }
        main { min-height: calc(100vh - 130px); }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
    <div class="container-fluid px-4">
        <a class="navbar-brand d-flex align-items-center gap-2" href="<%= ctx %>/bienvenida">
            <i class="bi bi-hospital"></i>
            <span class="fw-bold">Sistema Hospitalario</span>
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                <li class="nav-item">
                    <a class="nav-link <%= uri.contains("/bienvenida") || uri.contains("/agenda") ? "active" : "" %>"
                       href="<%= ctx %>/agenda">
                        <i class="bi bi-calendar-check me-1"></i>Mi Agenda
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <%= uri.contains("/nuevaCita") ? "active" : "" %>"
                       href="<%= ctx %>/nuevaCita">
                        <i class="bi bi-plus-circle me-1"></i>Nueva Cita
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link <%= uri.contains("/buscarPaciente") ? "active" : "" %>"
                       href="<%= ctx %>/buscarPaciente">
                        <i class="bi bi-search me-1"></i>Buscar Paciente
                    </a>
                </li>
            </ul>
            <div class="d-flex align-items-center gap-3">
                <% if (doctorNav != null) { %>
                <span class="text-white-50 small">
                    <i class="bi bi-person-circle me-1"></i><%= doctorNav.getNombreCompleto() %>
                </span>
                <% } %>
                <a href="<%= ctx %>/logout" class="btn btn-outline-light btn-sm">
                    <i class="bi bi-box-arrow-right me-1"></i>Salir
                </a>
            </div>
        </div>
    </div>
</nav>
<main class="container-fluid px-4 py-4">
