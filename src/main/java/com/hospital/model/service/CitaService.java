package com.hospital.model.service;

import com.hospital.model.dao.CitaDAO;
import com.hospital.model.dao.DoctorDAO;
import com.hospital.model.dao.PacienteDAO;
import com.hospital.model.entity.Cita;
import com.hospital.model.entity.EstadoCita;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.inject.Inject;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@ApplicationScoped
public class CitaService {

    @Inject private CitaDAO citaDAO;
    @Inject private DoctorDAO doctorDAO;
    @Inject private PacienteDAO pacienteDAO;

    /**
     * BPMN Pasos 3-5: Agenda una cita validando disponibilidad del doctor.
     * Lanza ConflictoAgendaException si el horario esta ocupado.
     */
    public Cita agendarCita(Long doctorId, Long pacienteId,
                            LocalDateTime inicio, int duracionMinutos,
                            String observaciones) throws ConflictoAgendaException {

        if (inicio == null)
            throw new IllegalArgumentException("La fecha y hora de inicio son obligatorias.");
        if (inicio.isBefore(LocalDateTime.now()))
            throw new IllegalArgumentException("No se puede agendar una cita en el pasado.");
        if (duracionMinutos < 10 || duracionMinutos > 480)
            throw new IllegalArgumentException("La duracion debe estar entre 10 y 480 minutos.");

        LocalDateTime fin = inicio.plusMinutes(duracionMinutos);

        if (citaDAO.existeConflicto(doctorId, inicio, fin, null)) {
            throw new ConflictoAgendaException(
                "El doctor ya tiene una cita confirmada en ese horario. Elija otro turno.");
        }

        Cita cita = new Cita();
        cita.setDoctor(doctorDAO.buscarPorId(doctorId));
        cita.setPaciente(pacienteDAO.buscarPorId(pacienteId));
        cita.setFechaHoraInicio(inicio);
        cita.setFechaHoraFin(fin);
        cita.setEstado(EstadoCita.CONFIRMADA);
        cita.setObservaciones(observaciones);
        citaDAO.registrar(cita);
        return cita;
    }

    public List<Cita> obtenerAgendaDelDia(Long doctorId) {
        return citaDAO.agendaDelDia(doctorId, LocalDate.now());
    }

    public List<Cita> obtenerAgendaPorFecha(Long doctorId, LocalDate fecha) {
        return citaDAO.agendaDelDia(doctorId, fecha);
    }

    public List<Cita> obtenerCitasDePaciente(Long pacienteId) {
        return citaDAO.citasPorPaciente(pacienteId);
    }

    public void cambiarEstadoCita(Long citaId, EstadoCita nuevoEstado) {
        Cita cita = citaDAO.buscarPorId(citaId);
        if (cita == null) throw new IllegalArgumentException("Cita no encontrada: " + citaId);
        if (cita.getEstado() != EstadoCita.CONFIRMADA)
            throw new IllegalArgumentException("Solo se puede cambiar una cita CONFIRMADA.");
        cita.setEstado(nuevoEstado);
        citaDAO.actualizar(cita);
    }

    /** Excepcion de dominio para conflicto de agenda (BPMN Paso 5) */
    public static class ConflictoAgendaException extends Exception {
        public ConflictoAgendaException(String msg) { super(msg); }
    }
}
