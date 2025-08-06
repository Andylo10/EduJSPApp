<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2 class="mb-4">Listado de Carreras</h2>

<a href="carreras?accion=nuevo" class="btn btn-primary mb-3">Registrar Nueva Carrera</a>

<table class="table table-striped table-bordered">
  <thead class="table-dark">
  <tr>
    <th>#</th>
    <th>Nombre</th>
    <th>Código</th>
    <th>Facultad</th>
    <th>Nivel</th>
    <th>Modalidades</th>
    <th>Activa</th>
    <th>Acciones</th>
  </tr>
  </thead>
  <tbody>
  <c:forEach var="c" items="${listaCarreras}">
    <tr>
      <td>${c.id}</td>
      <td>${c.nombre}</td>
      <td>${c.codigo}</td>
      <td>${c.facultad}</td>
      <td>${c.nivel}</td>
      <td>
        <c:forEach var="m" items="${c.modalidades}">
          <span class="badge bg-info text-dark">${m}</span>
        </c:forEach>
      </td>
      <td>
        <c:choose>
          <c:when test="${c.estadoActiva}">
            <span class="badge bg-success">Sí</span>
          </c:when>
          <c:otherwise>
            <span class="badge bg-secondary">No</span>
          </c:otherwise>
        </c:choose>
      </td>
      <td>
        <a href="carreras?accion=editar&id=${c.id}" class="btn btn-sm btn-warning">Editar</a>
        <a href="carreras?accion=eliminar&id=${c.id}" class="btn btn-sm btn-danger" onclick="return confirm('¿Eliminar esta carrera?');">Eliminar</a>
      </td>
    </tr>
  </c:forEach>
  </tbody>
</table>

