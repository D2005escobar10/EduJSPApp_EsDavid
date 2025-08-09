<%--
  Created by IntelliJ IDEA.
  User: dresc
  Date: 8/08/2025
  Time: 15:28
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/templates/head.jsp" />
<jsp:include page="/templates/menu.jsp" />

<div class="container mt-4">
  <h2>Listado de Carreras</h2>
  <a href="${pageContext.request.contextPath}/CarreraControlador?accion=nuevo" class="btn btn-success mb-3">Nueva Carrera</a>

  <table class="table table-bordered">
    <thead>
    <tr>
      <th>ID</th>
      <th>Nombre</th>
      <th>Código</th>
      <th>Facultad</th>
      <th>Nivel</th>
      <th>Modalidades</th>
      <th>Estado</th>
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
            ${m}<br>
          </c:forEach>
        </td>
        <td>
          <c:choose>
            <c:when test="${c.estadoActiva}">Activa</c:when>
            <c:otherwise>Suspendida</c:otherwise>
          </c:choose>
        </td>
        <td>
          <a href="${pageContext.request.contextPath}/CarreraControlador?accion=editar&id=${c.id}" class="btn btn-warning btn-sm">Editar</a>
          <a href="${pageContext.request.contextPath}/CarreraControlador?accion=eliminar&id=${c.id}" class="btn btn-danger btn-sm">Eliminar</a>
        </td>
      </tr>
    </c:forEach>
    </tbody>
  </table>
</div>

<jsp:include page="/templates/footer.jsp" />

</body>
</html>
