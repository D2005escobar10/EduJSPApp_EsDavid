package com.darwinruiz.edujspapp.repositories;

import java.util.List;
import java.util.ArrayList;
import java.util.List;

public class ProfesorRepositorio {
    private int id;
    private String nombre;
    private String email;
    private String genero;
    private boolean tiempoCompleto;
    private String especialidad;
    private List<String> cursos;
    private String observaciones;
    private String fechaIngreso;

    public ProfesorRepositorio(int id, String nombre, String email, String genero,
                    boolean tiempoCompleto, String especialidad,
                    List<String> cursos, String observaciones, String fechaIngreso) {
        this.id = id;
        this.nombre = nombre;
        this.email = email;
        this.genero = genero;
        this.tiempoCompleto = tiempoCompleto;
        this.especialidad = especialidad;
        this.cursos = cursos;
        this.observaciones = observaciones;
        this.fechaIngreso = fechaIngreso;
    }

    // Getters y setters

    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }
    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }

    public String getGenero() {
        return genero;
    }
    public void setGenero(String genero) {
        this.genero = genero;
    }

    public boolean isTiempoCompleto() {
        return tiempoCompleto;
    }
    public void setTiempoCompleto(boolean tiempoCompleto) {
        this.tiempoCompleto = tiempoCompleto;
    }

    public String getEspecialidad() {
        return especialidad;
    }
    public void setEspecialidad(String especialidad) {
        this.especialidad = especialidad;
    }

    public List<String> getCursos() {
        return cursos;
    }
    public void setCursos(List<String> cursos) {
        this.cursos = cursos;
    }

    public String getObservaciones() {
        return observaciones;
    }
    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }

    public String getFechaIngreso() {
        return fechaIngreso;
    }
    public void setFechaIngreso(String fechaIngreso) {
        this.fechaIngreso = fechaIngreso;
    }
}
