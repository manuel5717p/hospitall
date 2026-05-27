package com.hospital.model.controller;

import com.hospital.model.entity.Cita;
import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.EstadoCita;
import com.hospital.model.entity.Paciente;
import com.hospital.model.service.CitaService;
import com.hospital.model.service.CitaService.ConflictoAgendaException;
import com.hospital.model.service.PacienteService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet(name = "CitaController",
    urlPatterns = {"/bienvenida", "/agenda", "/nuevaCita", "/guardarCita", "/cambiarEstado"})
public class CitaController extends HttpServlet {

    @Inject private CitaService citaService;
    @Inject private PacienteService pacienteService;

    private static final DateTimeFormatter FMT = DateTimeFormatter.ofPattern("yyyy-MM-dd'T'HH:mm");

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String uri = req.getRequestURI();
        if (uri.endsWith("/bienvenida") || uri.endsWith("/agenda")) {
            mostrarAgenda(req, resp);
        } else if (uri.endsWith("/nuevaCita")) {
            mostrarFormulario(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String uri = req.getRequestURI();
        if (uri.endsWith("/guardarCita")) {
            guardarCita(req, resp);
        } else if (uri.endsWith("/cambiarEstado")) {
            cambiarEstado(req, resp);
        }
    }

    private void mostrarAgenda(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Doctor doctor = getDoctor(req);
        List<Cita> agenda = citaService.obtenerAgendaDelDia(doctor.getId());
        req.setAttribute("agenda", agenda);
        req.setAttribute("doctor", doctor);
        req.getRequestDispatcher("/bienvenida.jsp").forward(req, resp);
    }

    private void mostrarFormulario(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String pid = req.getParameter("pacienteId");
        if (pid != null && !pid.isBlank()) {
            req.setAttribute("pacientePreseleccionado",
                pacienteService.buscarPorId(Long.parseLong(pid)));
        }
        req.getRequestDispatcher("/jsp/citas/nueva-cita.jsp").forward(req, resp);
    }

    private void guardarCita(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Doctor doctor = getDoctor(req);
        try {
            Long pacienteId  = Long.parseLong(req.getParameter("pacienteId"));
            LocalDateTime inicio = LocalDateTime.parse(req.getParameter("fechaHoraInicio"), FMT);
            int duracion     = Integer.parseInt(req.getParameter("duracionMinutos"));
            String obs       = req.getParameter("observaciones");
            citaService.agendarCita(doctor.getId(), pacienteId, inicio, duracion, obs);
            resp.sendRedirect(req.getContextPath() + "/agenda?exito=true");
        } catch (ConflictoAgendaException e) {
            req.setAttribute("errorConflicto", e.getMessage());
            recargarFormulario(req, resp);
        } catch (IllegalArgumentException e) {
            req.setAttribute("errorValidacion", e.getMessage());
            recargarFormulario(req, resp);
        }
    }

    private void recargarFormulario(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String pid = req.getParameter("pacienteId");
        if (pid != null && !pid.isBlank()) {
            req.setAttribute("pacientePreseleccionado",
                pacienteService.buscarPorId(Long.parseLong(pid)));
        }
        req.setAttribute("fechaHoraInicio", req.getParameter("fechaHoraInicio"));
        req.setAttribute("duracionMinutos", req.getParameter("duracionMinutos"));
        req.setAttribute("observaciones",   req.getParameter("observaciones"));
        req.getRequestDispatcher("/jsp/citas/nueva-cita.jsp").forward(req, resp);
    }

    private void cambiarEstado(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            citaService.cambiarEstadoCita(
                Long.parseLong(req.getParameter("citaId")),
                EstadoCita.valueOf(req.getParameter("estado")));
        } catch (IllegalArgumentException ignored) {}
        resp.sendRedirect(req.getContextPath() + "/agenda");
    }

    private Doctor getDoctor(HttpServletRequest req) {
        return (Doctor) req.getSession(false).getAttribute("doctorLogueado");
    }
}
