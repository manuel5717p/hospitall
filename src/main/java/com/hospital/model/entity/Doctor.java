package com.hospital.model.entity;

import jakarta.persistence.*;
import java.io.Serializable;

@Entity
@Table(name = "usuario")
public class Doctor implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "usuario", nullable = false, unique = true, length = 50)
    private String username;

    @Column(name = "clave", nullable = false, length = 100)
    private String clave;

    @Column(name = "estado", nullable = false)
    private Integer estado;

    @Column(name = "nombre", length = 100)
    private String nombre;

    @Column(name = "apellido", length = 100)
    private String apellido;

    @Column(name = "especialidad", length = 100)
    private String especialidad;

    public Doctor() {}

    public Long getId()                          { return id; }
    public void setId(Long id)                   { this.id = id; }
    public String getUsername()                  { return username; }
    public void setUsername(String username)     { this.username = username; }
    public String getClave()                     { return clave; }
    public void setClave(String clave)           { this.clave = clave; }
    public Integer getEstado()                   { return estado; }
    public void setEstado(Integer estado)        { this.estado = estado; }
    public String getNombre()                    { return nombre; }
    public void setNombre(String nombre)         { this.nombre = nombre; }
    public String getApellido()                  { return apellido; }
    public void setApellido(String apellido)     { this.apellido = apellido; }
    public String getEspecialidad()              { return especialidad; }
    public void setEspecialidad(String e)        { this.especialidad = e; }

    public String getNombreCompleto() {
        if (nombre != null && apellido != null) return "Dr. " + nombre + " " + apellido;
        return "Dr. " + username;
    }
}
