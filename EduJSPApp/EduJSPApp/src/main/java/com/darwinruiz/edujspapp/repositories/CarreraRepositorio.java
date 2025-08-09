package com.darwinruiz.edujspapp.repositories;

import com.darwinruiz.edujspapp.models.Carrera;
import java.util.ArrayList;
import java.util.List;

public class CarreraRepositorio {
    private static List<Carrera> carreras = new ArrayList<>();

    public List<Carrera> listar() {
        return carreras;
    }

    public void agregar(Carrera carrera) {
        carreras.add(carrera);
    }

    public Carrera buscarPorId(int id) {
        return carreras.stream()
                .filter(c -> c.getId() == id)
                .findFirst()
                .orElse(null);
    }

    public void actualizar(Carrera carreraActualizada) {
        Carrera existente = buscarPorId(carreraActualizada.getId());
        if (existente != null) {
            existente.setNombre(carreraActualizada.getNombre());
            existente.setCodigo(carreraActualizada.getCodigo());
            existente.setFacultad(carreraActualizada.getFacultad());
            existente.setNivel(carreraActualizada.getNivel());
            existente.setModalidades(carreraActualizada.getModalidades());
            existente.setEstadoActiva(carreraActualizada.isEstadoActiva());
            existente.setDescripcion(carreraActualizada.getDescripcion());
        }
    }

    public void eliminar(int id) {
        carreras.removeIf(c -> c.getId() == id);
    }
}


