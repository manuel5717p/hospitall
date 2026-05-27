package com.hospital.model.entity;

import jakarta.persistence.*;
import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "historial_clinico")
public class HistorialClinico implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "paciente_id", nullable = false)
    private Paciente paciente;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "doctor_id", nullable = false)
    private Doctor doctor;

    @Column(name = "fecha_atencion", nullable = false)
    private LocalDateTime fechaAtencion;

    @Column(name = "diagnostico", nullable = false, columnDefinition = "TEXT")
    private String diagnostico;

    @Column(name = "tratamiento", columnDefinition = "TEXT")
    private String tratamiento;

    @Column(name = "observaciones", columnDefinition = "TEXT")
    private String observaciones;

    public HistorialClinico() {}

    @PrePersist
    public void antesDeGuardar() {
        if (this.fechaAtencion == null) this.fechaAtencion = LocalDateTime.now();
    }

    public Long getId()                              { return id; }
    public void setId(Long id)                       { this.id = id; }
    public Paciente getPaciente()                    { return paciente; }
    public void setPaciente(Paciente paciente)       { this.paciente = paciente; }
    public Doctor getDoctor()                        { return doctor; }
    public void setDoctor(Doctor doctor)             { this.doctor = doctor; }
    public LocalDateTime getFechaAtencion()          { return fechaAtencion; }
    public void setFechaAtencion(LocalDateTime fa)   { this.fechaAtencion = fa; }
    public String getDiagnostico()                   { return diagnostico; }
    public void setDiagnostico(String diagnostico)   { this.diagnostico = diagnostico; }
    public String getTratamiento()                   { return tratamiento; }
    public void setTratamiento(String tratamiento)   { this.tratamiento = tratamiento; }
    public String getObservaciones()                 { return observaciones; }
    public void setObservaciones(String obs)         { this.observaciones = obs; }
}
