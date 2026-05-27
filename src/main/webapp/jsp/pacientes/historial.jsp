<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.hospital.model.entity.*,java.util.*,java.time.format.*" %>
<%
    if (session.getAttribute("doctorLogueado") == null) {
        response.sendRedirect(request.getContextPath() + "/login"); return;
    }
    Paciente paciente          = (Paciente)          request.getAttribute("paciente");
    List<HistorialClinico> hist = (List<HistorialClinico>) request.getAttribute("historial");
    if (paciente == null) { response.sendRedirect(request.getContextPath() + "/buscarPaciente"); return; }
    if (hist == null) hist = new ArrayList<>();
    DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");
    String ctx = request.getContextPath();
%>
<%@ include file="/global/cabecera.jsp" %>

<%-- Header del paciente --%>
<div class="d-flex align-items-center gap-2 mb-4">
    <a href="<%= ctx %>/buscarPaciente" class="btn btn-sm btn-outline-secondary">
        <i class="bi bi-arrow-left"></i>
    </a>
    <div>
        <h2 class="mb-0 fw-bold">Historial Clínico</h2>
        <span class="text-muted">
            <i class="bi bi-person-circle me-1"></i>
            <%= paciente.getNombreCompleto() %> &nbsp;·&nbsp;
            <code><%= paciente.getHistoriaClinica() %></code>
        </span>
    </div>
    <div class="ms-auto">
        <a href="<%= ctx %>/nuevaCita?pacienteId=<%= paciente.getId() %>"
           class="btn btn-primary btn-sm">
            <i class="bi bi-calendar-plus me-1"></i>Nueva Cita
        </a>
    </div>
</div>

<% if (hist.isEmpty()) { %>
<div class="card border-0 shadow-sm">
    <div class="card-body text-center py-5 text-muted">
        <i class="bi bi-file-medical fs-1 d-block mb-3 opacity-25"></i>
        <p class="mb-1 fs-5">Sin historial clínico registrado</p>
        <small>Este paciente no tiene episodios médicos previos en el sistema.</small>
    </div>
</div>
<% } else { %>

<%-- Línea de tiempo clínica --%>
<div class="position-relative" style="padding-left: 2rem;">
    <%-- Línea vertical --%>
    <div class="position-absolute top-0 start-0 h-100"
         style="width:2px; background:#dee2e6; left:0.65rem;"></div>

    <% for (HistorialClinico h : hist) { %>
    <div class="position-relative mb-4">
        <%-- Punto en la línea de tiempo --%>
        <div class="position-absolute rounded-circle bg-primary border border-white border-2"
             style="width:14px; height:14px; left:-1.95rem; top:1.1rem; box-shadow:0 0 0 3px #e7f1ff;">
        </div>

        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white d-flex justify-content-between align-items-start py-3">
                <div>
                    <div class="fw-bold fs-6">
                        <i class="bi bi-calendar3 me-1 text-primary"></i>
                        <%= h.getFechaAtencion().format(fmt) %>
                    </div>
                    <div class="text-muted small">
                        Atendido por: <strong><%= h.getDoctor().getNombreCompleto() %></strong>
                        <% if (h.getDoctor().getEspecialidad() != null) { %>
                        &nbsp;·&nbsp; <%= h.getDoctor().getEspecialidad() %>
                        <% } %>
                    </div>
                </div>
            </div>
            <div class="card-body">
                <div class="row g-3">
                    <div class="col-md-6">
                        <div class="p-3 rounded-3 bg-danger bg-opacity-10 h-100">
                            <div class="fw-semibold text-danger mb-1">
                                <i class="bi bi-clipboard2-pulse me-1"></i>Diagnóstico
                            </div>
                            <div><%= h.getDiagnostico() %></div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="p-3 rounded-3 bg-success bg-opacity-10 h-100">
                            <div class="fw-semibold text-success mb-1">
                                <i class="bi bi-capsule me-1"></i>Tratamiento
                            </div>
                            <div><%= h.getTratamiento() != null ? h.getTratamiento() : "—" %></div>
                        </div>
                    </div>
                    <% if (h.getObservaciones() != null && !h.getObservaciones().isBlank()) { %>
                    <div class="col-12">
                        <div class="p-3 rounded-3 bg-light">
                            <div class="fw-semibold text-muted mb-1">
                                <i class="bi bi-chat-left-text me-1"></i>Observaciones
                            </div>
                            <div class="text-muted"><%= h.getObservaciones() %></div>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
    <% } %>
</div>
<% } %>

<%@ include file="/global/pie.jsp" %>
