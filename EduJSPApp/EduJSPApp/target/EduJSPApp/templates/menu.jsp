<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<nav class="navbar navbar-expand-lg navbar-light flex-column p-3">
    <a class="navbar-brand mb-4" href="${pageContext.request.contextPath}/index.jsp">EduJSPApp</a>
    <ul class="nav flex-column">
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/alumnos">Lista de Alumnos</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/alumnos?accion=nuevo">Nuevo Alumno</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/profesores">Registrar Profesor</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/profesores?accion=listar">Ver Profesores</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/CarreraControlador?accion=nuevo">Registrar Carrera</a></li>
        <li class="nav-item"><a class="nav-link" href="${pageContext.request.contextPath}/CarreraControlador?accion=listar">Listar Carreras</a></li>
    </ul>
</nav>
