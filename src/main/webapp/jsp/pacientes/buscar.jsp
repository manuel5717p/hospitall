<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.hospital.model.entity.*" %>
<%
    if (session.getAttribute("doctorLogueado") == null) {
        response.sendRedirect(request.getContextPath() + "/login"); return;
    }
    Paciente paciente    = (Paciente) request.getAttribute("paciente");
    String hcBuscada     = (String)  request.getAttribute("hcBuscada");
    boolean noEncontrado = Boolean.TRUE.equals(request.getAttribute("noEncontrado"));
    String errorPaciente = (String)  request.getAttribute("errorPaciente");
    String hcPreload     = (String)  request.getAttribute("hcPreload");
    boolean registrado   = "true".equals(request.getParameter("registrado"));
    String ctx           = request.getContextPath();
%>
<%@ include file="/global/cabecera.jsp" %>

<h2 class="fw-bold mb-4"><i class="bi bi-person-search me-2 text-primary"></i>Buscar Paciente</h2>

<%-- Alertas --%>
<% if (registrado) { %>
<div class="alert alert-success d-flex align-items-center gap-2 alert-dismissible fade show">
    <i class="bi bi-check-circle-fill fs-5"></i>
    <span>Paciente registrado exitosamente.</span>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
<% } %>
<% if (errorPaciente != null) { %>
<div class="alert alert-danger d-flex align-items-center gap-2">
    <i class="bi bi-exclamation-triangle-fill fs-5"></i>
    <span><%= errorPaciente %></span>
</div>
<% } %>

<%-- Buscador --%>
<div class="card border-0 shadow-sm mb-4">
    <div class="card-body">
        <form method="get" action="<%= ctx %>/buscarPaciente" class="row g-3 align-items-end">
            <div class="col-md-6">
                <label class="form-label fw-semibold">Historia Clínica</label>
                <input type="text" name="hc" class="form-control form-control-lg"
                       placeholder="Ej: HC-0001"
                       value="<%= hcBuscada != null ? hcBuscada : (hcPreload != null ? hcPreload : "") %>"
                       autofocus/>
            </div>
            <div class="col-md-3">
                <button type="submit" class="btn btn-primary btn-lg w-100">
                    <i class="bi bi-search me-1"></i>Buscar
                </button>
            </div>
        </form>
    </div>
</div>

<%-- Resultado de búsqueda --%>
<% if (paciente != null) { %>
<div class="card border-0 shadow-sm mb-4">
    <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
        <h5 class="mb-0 fw-bold"><i class="bi bi-person-circle me-2 text-success"></i>Paciente Encontrado</h5>
        <span class="badge bg-success-subtle text-success border border-success-subtle fs-6">
            <i class="bi bi-check-circle me-1"></i><%= paciente.getHistoriaClinica() %>
        </span>
    </div>
    <div class="card-body">
        <div class="row g-3">
            <div class="col-md-6">
                <label class="text-muted small">Nombre completo</label>
                <div class="fw-semibold fs-5"><%= paciente.getNombreCompleto() %></div>
            </div>
            <div class="col-md-3">
                <label class="text-muted small">Género</label>
                <div class="fw-semibold">
                    <% if ("M".equals(paciente.getGenero()))      { %>Masculino
                    <% } else if ("F".equals(paciente.getGenero())) { %>Femenino
                    <% } else { %><%= paciente.getGenero() != null ? paciente.getGenero() : "—" %><% } %>
                </div>
            </div>
            <div class="col-md-3">
                <label class="text-muted small">Fecha de nacimiento</label>
                <div class="fw-semibold">
                    <%= paciente.getFechaNacimiento() != null
                        ? paciente.getFechaNacimiento().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"))
                        : "—" %>
                </div>
            </div>
            <div class="col-md-4">
                <label class="text-muted small">Teléfono</label>
                <div><%= paciente.getTelefono() != null ? paciente.getTelefono() : "—" %></div>
            </div>
            <div class="col-md-4">
                <label class="text-muted small">Email</label>
                <div><%= paciente.getEmail() != null ? paciente.getEmail() : "—" %></div>
            </div>
            <div class="col-md-4">
                <label class="text-muted small">Registrado</label>
                <div><%= paciente.getFechaRegistro() != null
                    ? paciente.getFechaRegistro().format(java.time.format.DateTimeFormatter.ofPattern("dd/MM/yyyy"))
                    : "—" %></div>
            </div>
        </div>
        <hr class="my-3"/>
        <div class="d-flex gap-2 flex-wrap">
            <a href="<%= ctx %>/nuevaCita?pacienteId=<%= paciente.getId() %>"
               class="btn btn-primary">
                <i class="bi bi-calendar-plus me-1"></i>Nueva Cita
            </a>
            <a href="<%= ctx %>/historialPaciente?id=<%= paciente.getId() %>"
               class="btn btn-outline-secondary">
                <i class="bi bi-clock-history me-1"></i>Ver Historial Clínico
            </a>
        </div>
    </div>
</div>

<% } else if (noEncontrado) { %>
<%-- Paciente no encontrado: mostrar formulario de registro rápido --%>
<div class="alert alert-warning d-flex align-items-center gap-2 mb-4">
    <i class="bi bi-person-x-fill fs-4"></i>
    <div>
        <strong>Paciente no encontrado</strong> con Historia Clínica
        <code><%= hcBuscada %></code>.
        Complete el formulario para registrarlo.
    </div>
</div>

<div class="card border-0 shadow-sm">
    <div class="card-header bg-white py-3">
        <h5 class="mb-0 fw-bold"><i class="bi bi-person-plus me-2 text-primary"></i>Registro Rápido de Paciente</h5>
    </div>
    <div class="card-body">
        <form method="post" action="<%= ctx %>/guardarPaciente">
            <div class="row g-3">
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Historia Clínica <span class="text-danger">*</span></label>
                    <input type="text" name="historiaClinica" class="form-control"
                           value="<%= hcBuscada != null ? hcBuscada.toUpperCase() : "" %>" required/>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Nombre <span class="text-danger">*</span></label>
                    <input type="text" name="nombre" class="form-control" required/>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Apellido <span class="text-danger">*</span></label>
                    <input type="text" name="apellido" class="form-control" required/>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Fecha de Nacimiento</label>
                    <input type="date" name="fechaNacimiento" class="form-control"/>
                </div>
                <div class="col-md-2">
                    <label class="form-label fw-semibold">Género</label>
                    <select name="genero" class="form-select">
                        <option value="">—</option>
                        <option value="M">Masculino</option>
                        <option value="F">Femenino</option>
                        <option value="O">Otro</option>
                    </select>
                </div>
                <div class="col-md-3">
                    <label class="form-label fw-semibold">Teléfono</label>
                    <input type="tel" name="telefono" class="form-control"/>
                </div>
                <div class="col-md-4">
                    <label class="form-label fw-semibold">Email</label>
                    <input type="email" name="email" class="form-control"/>
                </div>
            </div>
            <div class="mt-4 d-flex gap-2">
                <button type="submit" class="btn btn-success fw-semibold">
                    <i class="bi bi-person-check me-1"></i>Registrar Paciente
                </button>
                <a href="<%= ctx %>/buscarPaciente" class="btn btn-outline-secondary">Cancelar</a>
            </div>
        </form>
    </div>
</div>
<% } %>

<%@ include file="/global/pie.jsp" %>
