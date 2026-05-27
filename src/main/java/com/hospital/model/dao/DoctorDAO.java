package com.hospital.model.dao;

import com.hospital.model.entity.Doctor;
import jakarta.enterprise.context.ApplicationScoped;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;

@ApplicationScoped
public class DoctorDAO {

    @PersistenceContext(unitName = "hospitalPU")
    private EntityManager em;

    public Doctor autenticar(String username, String clave) {
        try {
            return em.createQuery(
                "SELECT d FROM Doctor d WHERE d.username = :u AND d.clave = :c AND d.estado = 1",
                Doctor.class)
                .setParameter("u", username)
                .setParameter("c", clave)
                .getSingleResult();
        } catch (NoResultException e) {
            return null;
        }
    }

    public Doctor buscarPorId(Long id) {
        return em.find(Doctor.class, id);
    }
}
