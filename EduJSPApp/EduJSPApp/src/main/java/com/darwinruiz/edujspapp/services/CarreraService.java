package com.darwinruiz.edujspapp.services;

import com.darwinruiz.edujspapp.models.Carrera;

import java.util.ArrayList;
import java.util.List;

public class CarreraService {
    private static final List<Carrera> carreras = new ArrayList<>();
    private static int ultimoId = 0;

    public List<Carrera> listar() {
        return carreras;
    }

    public void guardar(Carrera carrera) {
        carrera.setId(++ultimoId);
        carreras.add(carrera);
    }

    public void actualizar(Carrera carrera) {
        for (int i = 0; i < carreras.size(); i++) {
            if (carreras.get(i).getId() == carrera.getId()) {
                carreras.set(i, carrera);
                break;
            }
        }
    }

    public Carrera buscarPorId(int id) {
        return carreras.stream().filter(c -> c.getId() == id).findFirst().orElse(null);
    }

    public void eliminar(int id) {
        carreras.removeIf(c -> c.getId() == id);
    }
}
