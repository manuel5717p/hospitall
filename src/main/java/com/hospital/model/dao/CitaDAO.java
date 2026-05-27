package com.hospital.model.dao;

import com.hospital.model.entity.Cita;
import com.hospital.model.entity.EstadoCita;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@ApplicationScoped
public class CitaDAO {

    @PersistenceContext(unitName = "hospitalPU")
    private EntityManager em;

    @Transactional
    public void registrar(Cita cita) { em.persist(cita); }

    @Transactional
    public void actualizar(Cita cita) { em.merge(cita); }

    /**
     * Detecta solapamiento de horarios para el doctor.
     * Dos intervalos [A,B] y [C,D] se solapan si: A < D AND B > C
     */
    public boolean existeConflicto(Long doctorId, LocalDateTime inicio,
                                   LocalDateTime fin, Long excludeId) {
        String jpql =
            "SELECT COUNT(c) FROM Cita c " +
            "WHERE c.doctor.id = :doctorId " +
            "AND c.estado = :estado " +
            "AND c.fechaHoraInicio < :fin " +
            "AND c.fechaHoraFin > :inicio " +
            (excludeId != null ? "AND c.id <> :excludeId" : "");

        var q = em.createQuery(jpql, Long.class)
            .setParameter("doctorId", doctorId)
            .setParameter("estado", EstadoCita.CONFIRMADA)
            .setParameter("inicio", inicio)
            .setParameter("fin", fin);

        if (excludeId != null) q.setParameter("excludeId", excludeId);
        return q.getSingleResult() > 0;
    }

    /** Agenda del dia del doctor, solo citas CONFIRMADAS, orden cronologico */
    public List<Cita> agendaDelDia(Long doctorId, LocalDate fecha) {
        return em.createQuery(
            "SELECT c FROM Cita c JOIN FETCH c.paciente " +
            "WHERE c.doctor.id = :doctorId AND c.estado = :estado " +
            "AND c.fechaHoraInicio >= :inicio AND c.fechaHoraInicio <= :fin " +
            "ORDER BY c.fechaHoraInicio ASC", Cita.class)
            .setParameter("doctorId", doctorId)
            .setParameter("estado", EstadoCita.CONFIRMADA)
            .setParameter("inicio", fecha.atStartOfDay())
            .setParameter("fin", fecha.atTime(LocalTime.MAX))
            .getResultList();
    }

    /** Todas las citas de un paciente, mas recientes primero */
    public List<Cita> citasPorPaciente(Long pacienteId) {
        return em.createQuery(
            "SELECT c FROM Cita c JOIN FETCH c.doctor " +
            "WHERE c.paciente.id = :id ORDER BY c.fechaHoraInicio DESC", Cita.class)
            .setParameter("id", pacienteId)
            .getResultList();
    }

    public Cita buscarPorId(Long id) { return em.find(Cita.class, id); }
}
