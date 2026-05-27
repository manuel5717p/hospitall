<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.hospital.model.entity.*,java.util.*,java.time.*,java.time.format.*" %>
<%
    Doctor doctor = (Doctor) session.getAttribute("doctorLogueado");
    if (doctor == null) { response.sendRedirect(request.getContextPath() + "/login"); return; }
    List<Cita> agenda = (List<Cita>) request.getAttribute("agenda");
    if (agenda == null) agenda = new ArrayList<>();
    String exito = request.getParameter("exito");
    DateTimeFormatter hora = DateTimeFormatter.ofPattern("HH:mm");
    DateTimeFormatter fecha = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    String hoy = LocalDate.now().format(DateTimeFormatter.ofPattern("EEEE, d 'de' MMMM yyyy",
        new java.util.Locale("es")));
    String ctx = request.getContextPath();
%>
<%@ include file="/global/cabecera.jsp" %>

<%-- Alerta de cita guardada exitosamente --%>
<% if ("true".equals(exito)) { %>
<div class="alert alert-success alert-dismissible fade show d-flex align-items-center gap-2" role="alert">
    <i class="bi bi-check-circle-fill fs-5"></i>
    <span><strong>¡Cita confirmada!</strong> La cita fue agendada exitosamente.</span>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
</div>
<% } %>

<%-- Header del dashboard --%>
<div class="d-flex flex-wrap justify-content-between align-items-center mb-4">
    <div>
        <h2 class="mb-1 fw-bold">Bienvenido, <%= doctor.getNombreCompleto() %></h2>
        <p class="text-muted mb-0 text-capitalize"><i class="bi bi-calendar3 me-1"></i><%= hoy %></p>
    </div>
    <a href="<%= ctx %>/nuevaCita" class="btn btn-primary">
        <i class="bi bi-plus-circle me-1"></i>Nueva Cita
    </a>
</div>

<%-- Tarjetas de resumen --%>
<div class="row g-3 mb-4">
    <div class="col-sm-4">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="rounded-3 bg-primary bg-opacity-10 p-3">
                    <i class="bi bi-calendar-check text-primary fs-3"></i>
                </div>
                <div>
                    <div class="fs-2 fw-bold text-primary"><%= agenda.size() %></div>
                    <div class="text-muted small">Citas hoy</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-sm-4">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="rounded-3 bg-success bg-opacity-10 p-3">
                    <i class="bi bi-person-lines-fill text-success fs-3"></i>
                </div>
                <div>
                    <div class="fs-2 fw-bold text-success"><%= agenda.size() %></div>
                    <div class="text-muted small">Pacientes a atender</div>
                </div>
            </div>
        </div>
    </div>
    <div class="col-sm-4">
        <div class="card border-0 shadow-sm h-100">
            <div class="card-body d-flex align-items-center gap-3">
                <div class="rounded-3 bg-info bg-opacity-10 p-3">
                    <i class="bi bi-search text-info fs-3"></i>
                </div>
                <div>
                    <a href="<%= ctx %>/buscarPaciente"
                       class="fs-6 fw-bold text-info text-decoration-none">Buscar paciente</a>
                    <div class="text-muted small">Por historia clínica</div>
                </div>
            </div>
        </div>
    </div>
</div>

<%-- Agenda del día --%>
<div class="card border-0 shadow-sm">
    <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
        <h5 class="mb-0 fw-bold"><i class="bi bi-list-check me-2 text-primary"></i>Agenda del Día</h5>
        <a href="<%= ctx %>/nuevaCita" class="btn btn-sm btn-outline-primary">
            <i class="bi bi-plus"></i> Agregar
        </a>
    </div>
    <div class="card-body p-0">
        <% if (agenda.isEmpty()) { %>
        <div class="text-center py-5 text-muted">
            <i class="bi bi-calendar-x fs-1 d-block mb-3 opacity-25"></i>
            <p class="mb-2">No hay citas programadas para hoy.</p>
            <a href="<%= ctx %>/nuevaCita" class="btn btn-primary btn-sm">
                <i class="bi bi-plus-circle me-1"></i>Agendar primera cita
            </a>
        </div>
        <% } else { %>
        <div class="table-responsive">
            <table class="table table-hover align-middle mb-0">
                <thead class="table-light">
                    <tr>
                        <th class="ps-4">Hora</th>
                        <th>Paciente</th>
                        <th>Historia Clínica</th>
                        <th>Duración</th>
                        <th>Estado</th>
                        <th class="text-end pe-4">Acciones</th>
                    </tr>
                </thead>
                <tbody>
                <% for (Cita c : agenda) {
                    long minutos = java.time.Duration.between(
                        c.getFechaHoraInicio(), c.getFechaHoraFin()).toMinutes();
                %>
                <tr>
                    <td class="ps-4">
                        <span class="fw-semibold"><%= c.getFechaHoraInicio().format(hora) %></span>
                        <span class="text-muted small"> – <%= c.getFechaHoraFin().format(hora) %></span>
                    </td>
                    <td>
                        <span class="fw-semibold"><%= c.getPaciente().getNombreCompleto() %></span>
                    </td>
                    <td>
                        <code><%= c.getPaciente().getHistoriaClinica() %></code>
                    </td>
                    <td><%= minutos %> min</td>
                    <td>
                        <span class="badge bg-success-subtle text-success border border-success-subtle">
                            <i class="bi bi-check-circle me-1"></i>Confirmada
                        </span>
                    </td>
                    <td class="text-end pe-4">
                        <div class="btn-group btn-group-sm">
                            <a href="<%= ctx %>/historialPaciente?id=<%= c.getPaciente().getId() %>"
                               class="btn btn-outline-secondary" title="Ver historial">
                                <i class="bi bi-clock-history"></i>
                            </a>
                            <a href="<%= ctx %>/nuevaCita?pacienteId=<%= c.getPaciente().getId() %>"
                               class="btn btn-outline-primary" title="Nueva cita">
                                <i class="bi bi-plus"></i>
                            </a>
                            <button type="button" class="btn btn-outline-success"
                                    title="Marcar completada"
                                    onclick="cambiarEstado(<%= c.getId() %>, 'COMPLETADA')">
                                <i class="bi bi-check-lg"></i>
                            </button>
                            <button type="button" class="btn btn-outline-danger"
                                    title="Cancelar cita"
                                    onclick="cambiarEstado(<%= c.getId() %>, 'CANCELADA')">
                                <i class="bi bi-x-lg"></i>
                            </button>
                        </div>
                    </td>
                </tr>
                <% } %>
                </tbody>
            </table>
        </div>
        <% } %>
    </div>
</div>

<%-- Form oculto para cambiar estado --%>
<form id="formEstado" method="post" action="<%= ctx %>/cambiarEstado" class="d-none">
    <input type="hidden" name="citaId" id="citaId"/>
    <input type="hidden" name="estado" id="estadoCita"/>
</form>

<script>
function cambiarEstado(citaId, estado) {
    if (!confirm('¿Confirma cambiar el estado de la cita a ' + estado + '?')) return;
    document.getElementById('citaId').value    = citaId;
    document.getElementById('estadoCita').value = estado;
    document.getElementById('formEstado').submit();
}
</script>

<%@ include file="/global/pie.jsp" %>
