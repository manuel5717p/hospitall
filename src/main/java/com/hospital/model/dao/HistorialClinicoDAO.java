package com.hospital.model.dao;

import com.hospital.model.entity.HistorialClinico;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;
import java.util.List;

@ApplicationScoped
public class HistorialClinicoDAO {

    @PersistenceContext(unitName = "hospitalPU")
    private EntityManager em;

    /** Historial del paciente, mas reciente primero (para linea de tiempo) */
    public List<HistorialClinico> buscarPorPaciente(Long pacienteId) {
        return em.createQuery(
            "SELECT h FROM HistorialClinico h JOIN FETCH h.doctor " +
            "WHERE h.paciente.id = :id ORDER BY h.fechaAtencion DESC",
            HistorialClinico.class)
            .setParameter("id", pacienteId)
            .getResultList();
    }

    @Transactional
    public void registrar(HistorialClinico h) { em.persist(h); }

    public HistorialClinico buscarPorId(Long id) {
        return em.find(HistorialClinico.class, id);
    }
}
