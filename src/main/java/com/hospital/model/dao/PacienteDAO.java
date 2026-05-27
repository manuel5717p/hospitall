package com.hospital.model.dao;

import com.hospital.model.entity.Paciente;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import jakarta.transaction.Transactional;

@ApplicationScoped
public class PacienteDAO {

    @PersistenceContext(unitName = "hospitalPU")
    private EntityManager em;

    public Paciente buscarPorHistoriaClinica(String hc) {
        try {
            return em.createQuery(
                "SELECT p FROM Paciente p WHERE p.historiaClinica = :hc", Paciente.class)
                .setParameter("hc", hc.trim().toUpperCase())
                .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    public boolean existePorHistoriaClinica(String hc) {
        Long count = em.createQuery(
            "SELECT COUNT(p) FROM Paciente p WHERE p.historiaClinica = :hc", Long.class)
            .setParameter("hc", hc.trim().toUpperCase())
            .getSingleResult();
        return count > 0;
    }

    public Paciente buscarPorId(Long id) {
        return em.find(Paciente.class, id);
    }

    @Transactional
    public void registrar(Paciente paciente) {
        paciente.setHistoriaClinica(paciente.getHistoriaClinica().trim().toUpperCase());
        em.persist(paciente);
    }

    @Transactional
    public void actualizar(Paciente paciente) {
        em.merge(paciente);
    }
}
