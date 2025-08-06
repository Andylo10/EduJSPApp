<%@ page contentType="text/html" pageEncoding="UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<nav class="navbar navbar-expand-lg navbar-light flex-column p-3">
    <a class="navbar-brand mb-4" href="${pageContext.request.contextPath}/index.jsp">EduJSPApp</a>
    <ul class="nav flex-column">

        <!-- Alumnos -->
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/alumnos">Lista de Alumnos</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/alumnos?accion=nuevo">Nuevo Alumno</a>
        </li>

        <!-- Profesores -->
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/profesores?accion=crear">Registrar Profesor</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/profesores?accion=listar">Ver Profesores</a>
        </li>

        <!-- Carreras (corregido) -->
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/carreras?accion=listar">Listar Carreras</a>
        </li>
        <li class="nav-item">
            <a class="nav-link" href="${pageContext.request.contextPath}/carreras?accion=nuevo">Registrar Carrera</a>
        </li>


    </ul>
</nav>
