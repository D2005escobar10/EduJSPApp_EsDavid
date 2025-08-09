<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h2>Listado de Carreras</h2>

<table class="table table-bordered table-striped">
  <thead>
  <tr>
    <th>ID</th>
    <th>Nombre</th>
    <th>Descripción</th>
    <th>Acciones</th>
  </tr>
  </thead>
  <tbody>
  <c:forEach var="carrera" items="${listaCarreras}">
    <tr>
      <td>${carrera.id}</td>
      <td>${carrera.nombre}</td>
      <td>${carrera.descripcion}</td>
      <td>
        <a href="${pageContext.request.contextPath}/CarreraControlador?accion=editar&id=${carrera.id}" class="btn btn-sm btn-warning">Editar</a>
        <a href="${pageContext.request.contextPath}/CarreraControlador?accion=eliminar&id=${carrera.id}"
           onclick="return confirm('¿Seguro que deseas eliminar esta carrera?')"
           class="btn btn-sm btn-danger">Eliminar</a>
      </td>
    </tr>
  </c:forEach>
  </tbody>
</table>

<a href="${pageContext.request.contextPath}/CarreraControlador?accion=nuevo" class="btn btn-primary">Agregar Nueva Carrera</a>


