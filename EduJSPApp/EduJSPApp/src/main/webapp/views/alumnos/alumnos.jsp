<%@ page contentType="text/html" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2 class="mb-4">Listado de Alumnos</h2>

<a href="alumnos?accion=nuevo" class="btn btn-primary mb-3">Nuevo Alumno</a>

<table class="table table-striped table-bordered">
    <thead class="table-dark">
    <tr>
        <th>#</th>
        <th>Nombre</th>
        <th>Carrera</th>
        <th>Acciones</th>
    </tr>
    </thead>
    <tbody>
    <c:forEach var="a" items="${alumnos}">
        <tr>
            <td>${a.id}</td>
            <td>${a.nombre}</td>
            <td>${a.carrera}</td>
            <td>
                <a href="alumnos?accion=editar&id=${a.id}" class="btn btn-sm btn-warning">Editar</a>
                <a href="alumnos?accion=eliminar&id=${a.id}" class="btn btn-sm btn-danger" onclick="return confirm('¿Eliminar alumno?');">Eliminar</a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>
