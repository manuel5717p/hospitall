package com.hospital.model.entity;

import jakarta.persistence.*;
import java.io.Serializable;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Table(name = "paciente")
public class Paciente implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "historia_clinica", nullable = false, unique = true, length = 20)
    private String historiaClinica;

    @Column(name = "nombre", nullable = false, length = 100)
    private String nombre;

    @Column(name = "apellido", nullable = false, length = 100)
    private String apellido;

    @Column(name = "fecha_nacimiento")
    private LocalDate fechaNacimiento;

    @Column(name = "genero", length = 1)
    private String genero;

    @Column(name = "telefono", length = 20)
    private String telefono;

    @Column(name = "email", length = 150)
    private String email;

    @Column(name = "direccion", length = 255)
    private String direccion;

    @Column(name = "fecha_registro", nullable = false)
    private LocalDateTime fechaRegistro;

    @OneToMany(mappedBy = "paciente", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Cita> citas = new ArrayList<>();

    @OneToMany(mappedBy = "paciente", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<HistorialClinico> historial = new ArrayList<>();

    public Paciente() {}

    @PrePersist
    public void antesDeGuardar() { this.fechaRegistro = LocalDateTime.now(); }

    public Long getId()                              { return id; }
    public void setId(Long id)                       { this.id = id; }
    public String getHistoriaClinica()               { return historiaClinica; }
    public void setHistoriaClinica(String hc)        { this.historiaClinica = hc; }
    public String getNombre()                        { return nombre; }
    public void setNombre(String nombre)             { this.nombre = nombre; }
    public String getApellido()                      { return apellido; }
    public void setApellido(String apellido)         { this.apellido = apellido; }
    public LocalDate getFechaNacimiento()            { return fechaNacimiento; }
    public void setFechaNacimiento(LocalDate fn)     { this.fechaNacimiento = fn; }
    public String getGenero()                        { return genero; }
    public void setGenero(String genero)             { this.genero = genero; }
    public String getTelefono()                      { return telefono; }
    public void setTelefono(String telefono)         { this.telefono = telefono; }
    public String getEmail()                         { return email; }
    public void setEmail(String email)               { this.email = email; }
    public String getDireccion()                     { return direccion; }
    public void setDireccion(String direccion)       { this.direccion = direccion; }
    public LocalDateTime getFechaRegistro()          { return fechaRegistro; }
    public void setFechaRegistro(LocalDateTime fr)   { this.fechaRegistro = fr; }
    public List<Cita> getCitas()                     { return citas; }
    public void setCitas(List<Cita> citas)           { this.citas = citas; }
    public List<HistorialClinico> getHistorial()     { return historial; }
    public void setHistorial(List<HistorialClinico> h) { this.historial = h; }
    public String getNombreCompleto()                { return nombre + " " + apellido; }
}
