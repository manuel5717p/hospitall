package com.hospital.model.controller;

import com.hospital.model.dao.HistorialClinicoDAO;
import com.hospital.model.entity.Doctor;
import com.hospital.model.entity.HistorialClinico;
import com.hospital.model.entity.Paciente;
import com.hospital.model.service.PacienteService;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "PacienteController",
    urlPatterns = {"/buscarPaciente", "/historialPaciente",
                   "/nuevoPacienteForm", "/guardarPaciente"})
public class PacienteController extends HttpServlet {

    @Inject private PacienteService pacienteService;
    @Inject private HistorialClinicoDAO historialDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String uri = req.getRequestURI();
        if (uri.endsWith("/buscarPaciente")) {
            buscarPaciente(req, resp);
        } else if (uri.endsWith("/historialPaciente")) {
            mostrarHistorial(req, resp);
        } else if (uri.endsWith("/nuevoPacienteForm")) {
            req.setAttribute("hcPreload", nvl(req.getParameter("hc")));
            req.getRequestDispatcher("/jsp/pacientes/buscar.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        if (req.getRequestURI().endsWith("/guardarPaciente")) {
            guardarPaciente(req, resp);
        }
    }

    private void buscarPaciente(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String hc = req.getParameter("hc");
        Paciente p = pacienteService.buscarPaciente(hc);
        req.setAttribute("paciente",     p);
        req.setAttribute("hcBuscada",    hc);
        req.setAttribute("noEncontrado", p == null && hc != null && !hc.isBlank());
        req.getRequestDispatcher("/jsp/pacientes/buscar.jsp").forward(req, resp);
    }

    private void mostrarHistorial(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr == null || idStr.isBlank()) {
            resp.sendRedirect(req.getContextPath() + "/buscarPaciente"); return;
        }
        Long pid = Long.parseLong(idStr);
        List<HistorialClinico> historial = historialDAO.buscarPorPaciente(pid);
        req.setAttribute("paciente",  pacienteService.buscarPorId(pid));
        req.setAttribute("historial", historial);
        req.getRequestDispatcher("/jsp/pacientes/historial.jsp").forward(req, resp);
    }

    private void guardarPaciente(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Paciente p = new Paciente();
        p.setHistoriaClinica(req.getParameter("historiaClinica"));
        p.setNombre(req.getParameter("nombre"));
        p.setApellido(req.getParameter("apellido"));
        p.setTelefono(req.getParameter("telefono"));
        p.setEmail(req.getParameter("email"));
        p.setGenero(req.getParameter("genero"));
        String fn = req.getParameter("fechaNacimiento");
        if (fn != null && !fn.isBlank()) p.setFechaNacimiento(LocalDate.parse(fn));
        try {
            pacienteService.registrarNuevoPaciente(p);
            resp.sendRedirect(req.getContextPath() + "/buscarPaciente?hc="
                + p.getHistoriaClinica() + "&registrado=true");
        } catch (IllegalArgumentException e) {
            req.setAttribute("errorPaciente", e.getMessage());
            req.setAttribute("hcPreload", p.getHistoriaClinica());
            req.getRequestDispatcher("/jsp/pacientes/buscar.jsp").forward(req, resp);
        }
    }

    private String nvl(String s) { return s != null ? s : ""; }
}
