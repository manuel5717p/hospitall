package com.hospital.model.entity;

import jakarta.persistence.*;
import java.io.Serializable;
import java.time.LocalDateTime;

@Entity
@Table(name = "cita", indexes = {
    @Index(name = "idx_cita_doctor_horario",
           columnList = "doctor_id, estado, fecha_hora_inicio, fecha_hora_fin")
})
public class Cita implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "doctor_id", nullable = false)
    private Doctor doctor;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "paciente_id", nullable = false)
    private Paciente paciente;

    @Column(name = "fecha_hora_inicio", nullable = false)
    private LocalDateTime fechaHoraInicio;

    @Column(name = "fecha_hora_fin", nullable = false)
    private LocalDateTime fechaHoraFin;

    @Enumerated(EnumType.STRING)
    @Column(name = "estado", nullable = false, length = 15)
    private EstadoCita estado;

    @Column(name = "observaciones", columnDefinition = "TEXT")
    private String observaciones;

    @Column(name = "fecha_creacion", nullable = false)
    private LocalDateTime fechaCreacion;

    public Cita() {}

    @PrePersist
    public void antesDeGuardar() {
        this.fechaCreacion = LocalDateTime.now();
        if (this.estado == null) this.estado = EstadoCita.CONFIRMADA;
    }

    public Long getId()                                { return id; }
    public void setId(Long id)                         { this.id = id; }
    public Doctor getDoctor()                          { return doctor; }
    public void setDoctor(Doctor doctor)               { this.doctor = doctor; }
    public Paciente getPaciente()                      { return paciente; }
    public void setPaciente(Paciente paciente)         { this.paciente = paciente; }
    public LocalDateTime getFechaHoraInicio()          { return fechaHoraInicio; }
    public void setFechaHoraInicio(LocalDateTime fhi)  { this.fechaHoraInicio = fhi; }
    public LocalDateTime getFechaHoraFin()             { return fechaHoraFin; }
    public void setFechaHoraFin(LocalDateTime fhf)     { this.fechaHoraFin = fhf; }
    public EstadoCita getEstado()                      { return estado; }
    public void setEstado(EstadoCita estado)           { this.estado = estado; }
    public String getObservaciones()                   { return observaciones; }
    public void setObservaciones(String obs)           { this.observaciones = obs; }
    public LocalDateTime getFechaCreacion()            { return fechaCreacion; }
    public void setFechaCreacion(LocalDateTime fc)     { this.fechaCreacion = fc; }
}
