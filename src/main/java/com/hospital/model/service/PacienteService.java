package com.hospital.model.service;

import com.hospital.model.dao.PacienteDAO;
import com.hospital.model.entity.Paciente;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;

@ApplicationScoped
public class PacienteService {

    @Inject
    private PacienteDAO pacienteDAO;

    /** BPMN Paso 1: busca paciente por Historia Clinica */
    public Paciente buscarPaciente(String historiaClinica) {
        if (historiaClinica == null || historiaClinica.isBlank()) return null;
        return pacienteDAO.buscarPorHistoriaClinica(historiaClinica);
    }

    /** BPMN Paso 2: registra nuevo paciente (formulario rapido) */
    public Paciente registrarNuevoPaciente(Paciente paciente) {
        if (pacienteDAO.existePorHistoriaClinica(paciente.getHistoriaClinica())) {
            throw new IllegalArgumentException(
                "Ya existe un paciente con la Historia Clinica: " + paciente.getHistoriaClinica());
        }
        pacienteDAO.registrar(paciente);
        return paciente;
    }

    public Paciente buscarPorId(Long id) {
        return pacienteDAO.buscarPorId(id);
    }
}
