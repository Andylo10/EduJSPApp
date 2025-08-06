<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container mt-5">
    <h2>${carrera.id > 0 ? 'Editar Carrera' : 'Registrar Nueva Carrera'}</h2>

    <form action="carreras" method="post">
        <input type="hidden" name="id" value="${carrera.id}" />
        <input type="hidden" name="accion" value="guardar" />

        <div class="form-group mb-3">
            <label>Nombre</label>
            <input class="form-control" type="text" name="nombre" value="${carrera.nombre}" required />
        </div>

        <div class="form-group mb-3">
            <label>Código</label>
            <input class="form-control" type="text" name="codigo" value="${carrera.codigo}" />
        </div>

        <div class="form-group mb-3">
            <label>Facultad</label>
            <input class="form-control" type="text" name="facultad" value="${carrera.facultad}" />
        </div>

        <div class="form-group mb-3">
            <label>Nivel</label>
            <select class="form-control" name="nivel">
                <option value="Técnico" ${carrera.nivel == 'Técnico' ? 'selected' : ''}>Técnico</option>
                <option value="Licenciatura" ${carrera.nivel == 'Licenciatura' ? 'selected' : ''}>Licenciatura</option>
                <option value="Maestría" ${carrera.nivel == 'Maestría' ? 'selected' : ''}>Maestría</option>
            </select>
        </div>

        <div class="form-group mb-3">
            <label>Modalidades</label><br />
            <c:forEach var="opcion" items="${['Presencial', 'Virtual', 'Semipresencial']}">
                <input type="checkbox" name="modalidades" value="${opcion}"
                       <c:if test="${fn:contains(carrera.modalidades, opcion)}">checked</c:if> />
                ${opcion}<br />
            </c:forEach>
        </div>

        <div class="form-check mb-3">
            <input class="form-check-input" type="checkbox" name="estadoActiva"
                   <c:if test="${carrera.estadoActiva}">checked</c:if> />
            <label class="form-check-label">Carrera Activa</label>
        </div>

        <div class="form-group mb-3">
            <label>Descripción</label>
            <textarea class="form-control" name="descripcion">${carrera.descripcion}</textarea>
        </div>

        <button type="submit" class="btn btn-success">Guardar</button>
        <a href="carreras?accion=listar" class="btn btn-secondary">Cancelar</a>
    </form>
</div>

<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
