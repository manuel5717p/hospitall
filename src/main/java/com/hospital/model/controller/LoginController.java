package com.hospital.model.controller;

import com.hospital.model.dao.DoctorDAO;
import com.hospital.model.entity.Doctor;
import jakarta.inject.Inject;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet(name = "LoginController", urlPatterns = {"/login", "/Login"})
public class LoginController extends HttpServlet {

    @Inject
    private DoctorDAO doctorDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session != null && session.getAttribute("doctorLogueado") != null) {
            resp.sendRedirect(req.getContextPath() + "/bienvenida");
            return;
        }
        req.setAttribute("error", "");
        req.getRequestDispatcher("/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        Doctor doctor = doctorDAO.autenticar(
            req.getParameter("usuario"), req.getParameter("clave"));

        if (doctor != null) {
            req.getSession(true).setAttribute("doctorLogueado", doctor);
            resp.sendRedirect(req.getContextPath() + "/bienvenida");
        } else {
            req.setAttribute("error", "Usuario o contraseña incorrectos.");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }
}
