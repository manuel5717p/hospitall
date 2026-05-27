<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.hospital.model.entity.*" %>
<%
    if (session.getAttribute("doctorLogueado") == null) {
        response.sendRedirect(request.getContextPath() + "/login"); return;
    }
    Paciente pre = (Paciente) request.getAttribute("pacientePreseleccionado");
    String errorConflicto  = (String) request.getAttribute("errorConflicto");
    String errorValidacion = (String) request.getAttribute("errorValidacion");
    String fhi  = (String) request.getAttribute("fechaHoraInicio");
    String dur  = (String) request.getAttribute("duracionMinutos");
    String obs  = (String) request.getAttribute("observaciones");
    String ctx  = request.getContextPath();
%>
<%@ include file="/global/cabecera.jsp" %>

<div class="d-flex align-items-center gap-2 mb-4">
    <a href="<%= ctx %>/agenda" class="btn btn-sm btn-outline-secondary">
        <i class="bi bi-arrow-left"></i>
    </a>
    <h2 class="mb-0 fw-bold">Nueva Cita</h2>
</div>

<%-- Alertas --%>
<% if (errorConflicto != null) { %>
<div class="alert alert-danger d-flex align-items-center gap-2">
    <i class="bi bi-exclamation-triangle-fill fs-5"></i>
    <div><strong>Conflicto de agenda:</strong> <%= errorConflicto %></div>
</div>
<% } %>
<% if (errorValidacion != null) { %>
<div class="alert alert-warning d-flex align-items-center gap-2">
    <i class="bi bi-exclamation-circle-fill fs-5"></i>
    <div><%= errorValidacion %></div>
</div>
<% } %>

<div class="row g-4">
    <%-- Columna izquierda: buscar paciente --%>
    <div class="col-lg-5">
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white py-3">
                <h5 class="mb-0 fw-bold"><i class="bi bi-person-search me-2 text-primary"></i>Paso 1 — Paciente</h5>
            </div>
            <div class="card-body">
                <%-- Búsqueda rápida --%>
                <div class="mb-3">
                    <label class="form-label fw-semibold">Buscar por Historia Clínica</label>
                    <div class="input-group">
                        <input type="text" id="hcBuscar" class="form-control"
                               placeholder="Ej: HC-0001" />
                        <button class="btn btn-outline-primary" type="button" onclick="buscarPaciente()">
                            <i class="bi bi-search"></i>
                        </button>
                    </div>
                </div>
                <div id="resultadoBusqueda"></div>

                <%-- Datos del paciente seleccionado --%>
                <% if (pre != null) { %>
                <div class="alert alert-info d-flex align-items-center gap-2 mb-0">
                    <i class="bi bi-person-check-fill fs-4"></i>
                    <div>
                        <div class="fw-semibold"><%= pre.getNombreCompleto() %></div>
                        <div class="small text-muted">HC: <code><%= pre.getHistoriaClinica() %></code></div>
                    </div>
                </div>
                <input type="hidden" id="pacienteId" name="pacienteId" value="<%= pre.getId() %>"/>
                <% } else { %>
                <div id="pacienteSeleccionado" class="alert alert-secondary d-none">
                    <i class="bi bi-person-check-fill me-2"></i>
                    <span id="pacienteNombre"></span>
                    <input type="hidden" id="pacienteId"/>
                </div>
                <% } %>

                <hr class="my-3"/>
                <a href="<%= ctx %>/buscarPaciente" class="btn btn-outline-secondary btn-sm w-100">
                    <i class="bi bi-person-plus me-1"></i>Registrar nuevo paciente
                </a>
            </div>
        </div>
    </div>

    <%-- Columna derecha: datos de la cita --%>
    <div class="col-lg-7">
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-white py-3">
                <h5 class="mb-0 fw-bold"><i class="bi bi-clock me-2 text-primary"></i>Paso 2 — Horario</h5>
            </div>
            <div class="card-body">
                <form method="post" action="<%= ctx %>/guardarCita" id="formCita">
                    <input type="hidden" name="pacienteId" id="pacienteIdForm"
                           value="<%= pre != null ? pre.getId() : "" %>"/>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Fecha y hora de inicio <span class="text-danger">*</span></label>
                        <input type="datetime-local" name="fechaHoraInicio" class="form-control"
                               value="<%= fhi != null ? fhi : "" %>" required/>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Duración <span class="text-danger">*</span></label>
                        <div class="row g-2">
                            <% int[] opciones = {15,20,30,45,60,90,120};
                               String selDur = dur != null ? dur : "30";
                            %>
                            <% for (int op : opciones) { %>
                            <div class="col-auto">
                                <input type="radio" class="btn-check" name="duracionMinutos"
                                       id="dur<%= op %>" value="<%= op %>"
                                       <%= selDur.equals(String.valueOf(op)) ? "checked" : "" %> required/>
                                <label class="btn btn-outline-primary btn-sm" for="dur<%= op %>">
                                    <%= op %> min
                                </label>
                            </div>
                            <% } %>
                        </div>
                    </div>

                    <div class="mb-4">
                        <label class="form-label fw-semibold">Observaciones / Motivo de consulta</label>
                        <textarea name="observaciones" class="form-control" rows="3"
                                  placeholder="Motivo de la consulta, síntomas previos..."
                        ><%= obs != null ? obs : "" %></textarea>
                    </div>

                    <button type="submit" class="btn btn-primary w-100 py-2 fw-semibold"
                            id="btnGuardar" <%= pre == null ? "disabled" : "" %>>
                        <i class="bi bi-calendar-plus me-1"></i>Confirmar Cita
                    </button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
function buscarPaciente() {
    const hc = document.getElementById('hcBuscar').value.trim();
    if (!hc) return;
    const ctx = '<%= ctx %>';
    fetch(ctx + '/buscarPaciente?hc=' + encodeURIComponent(hc), {
        headers: { 'X-Requested-With': 'XMLHttpRequest' }
    })
    .then(r => r.text())
    .then(html => {
        // Extrae datos del paciente del HTML retornado usando data-attributes
        // Solución simple: redirigir al formulario con el parámetro de búsqueda
        window.location.href = ctx + '/buscarPaciente?hc=' + encodeURIComponent(hc);
    });
}

// Habilitar botón si ya hay paciente preseleccionado
document.addEventListener('DOMContentLoaded', function() {
    const pid = document.getElementById('pacienteIdForm');
    const btn = document.getElementById('btnGuardar');
    if (pid && pid.value) btn.disabled = false;
});
</script>

<%@ include file="/global/pie.jsp" %>
