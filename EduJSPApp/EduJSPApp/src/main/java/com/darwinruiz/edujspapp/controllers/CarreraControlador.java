package com.darwinruiz.edujspapp.controllers;

import com.darwinruiz.edujspapp.models.Carrera;
import com.darwinruiz.edujspapp.services.CarreraService;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

@WebServlet("/carreras")
public class CarreraControlador extends HttpServlet {

    private final CarreraService servicio = new CarreraService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String accion = request.getParameter("accion");

        if (accion == null || accion.equals("listar")) {
            // Listar carreras
            request.setAttribute("listaCarreras", servicio.listar());
            request.setAttribute("vista", "/views/carreras/listarCarreras.jsp");

        } else if (accion.equals("nuevo")) {
            // Mostrar formulario vacío
            Carrera carreraNueva = new Carrera(); // con atributos vacíos
            carreraNueva.setEstadoActiva(true); // por defecto activa
            request.setAttribute("carrera", carreraNueva);
            request.setAttribute("vista", "/views/carreras/formularioCarrera.jsp");

        } else if (accion.equals("editar")) {
            // Editar carrera existente
            int id = Integer.parseInt(request.getParameter("id"));
            Carrera carrera = servicio.buscarPorId(id);
            request.setAttribute("carrera", carrera);
            request.setAttribute("vista", "/views/carreras/formularioCarrera.jsp");

        } else if (accion.equals("eliminar")) {
            // Eliminar carrera y redirigir
            int id = Integer.parseInt(request.getParameter("id"));
            servicio.eliminar(id);
            response.sendRedirect("carreras?accion=listar");
            return;
        }

        // Mostrar vista dentro de plantilla.jsp
        request.getRequestDispatcher("plantilla.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Recoger datos del formulario
        int id = request.getParameter("id").isEmpty() ? 0 : Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String codigo = request.getParameter("codigo");
        String facultad = request.getParameter("facultad");
        String nivel = request.getParameter("nivel");
        String[] modalidadesArray = request.getParameterValues("modalidades");
        List<String> modalidades = modalidadesArray != null ? Arrays.asList(modalidadesArray) : List.of();
        boolean estado = request.getParameter("estadoActiva") != null;
        String descripcion = request.getParameter("descripcion");

        // Crear objeto Carrera
        Carrera carrera = new Carrera(id, nombre, codigo, facultad, nivel, modalidades, estado, descripcion);

        // Guardar o actualizar según el ID
        if (id > 0) {
            servicio.actualizar(carrera);
        } else {
            servicio.guardar(carrera);
        }

        // Redirigir al listado
        response.sendRedirect("carreras?accion=listar");
    }
}
