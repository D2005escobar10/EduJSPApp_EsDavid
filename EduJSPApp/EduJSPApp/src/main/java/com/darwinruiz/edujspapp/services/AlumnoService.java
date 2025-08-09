package com.darwinruiz.edujspapp.services;

import com.darwinruiz.edujspapp.models.Alumno;
import com.darwinruiz.edujspapp.repositories.AlumnoRepositorio;

import java.util.List;

public class AlumnoService {
    private final AlumnoRepositorio repo = new AlumnoRepositorio();

    public List<Alumno> obtenerTodos() {
        return repo.listar();
    }

    public void registrar(Alumno alumno) {
        repo.agregar(alumno);
    }

    public Alumno buscarPorId(int id) {
        return repo.buscarPorId(id);
    }

    public void actualizar(Alumno alumno) {
        repo.actualizar(alumno);
    }

    public void eliminar(int id) {
        repo.eliminar(id);
    }
}

