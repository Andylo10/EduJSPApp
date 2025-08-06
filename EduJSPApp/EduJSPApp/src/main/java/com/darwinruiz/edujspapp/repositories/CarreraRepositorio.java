package com.darwinruiz.edujspapp.repositories;

import com.darwinruiz.edujspapp.models.Carrera;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

public class CarreraRepositorio {

    private static final List<Carrera> carreras = new ArrayList<>();
    private static int secuenciaId = 1;

    public CarreraRepositorio() {
        if (carreras.isEmpty()) {
            inicializarDatos();
        }
    }

    private void inicializarDatos() {
        carreras.add(new Carrera(secuenciaId++, "Ingeniería en Sistemas", "SIS01", "Ingeniería", "Licenciatura",
                Arrays.asList("Presencial", "Virtual"), true, "Carrera centrada en desarrollo de software."));
        carreras.add(new Carrera(secuenciaId++, "Arquitectura", "ARQ02", "Arquitectura", "Licenciatura",
                Arrays.asList("Presencial"), true, "Diseño arquitectónico y urbanismo."));
    }

    public List<Carrera> listar() {
        return carreras;
    }

    public void guardar(Carrera nuevaCarrera) {
        nuevaCarrera.setId(secuenciaId++);
        carreras.add(nuevaCarrera);
    }

    public Carrera buscarPorId(int id) {
        return carreras.stream().filter(c -> c.getId() == id).findFirst().orElse(null);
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
}
