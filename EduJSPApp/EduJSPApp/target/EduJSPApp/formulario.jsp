<%--
  Created by IntelliJ IDEA.
  User: dresc
  Date: 8/08/2025
  Time: 15:27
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
    <h2>${carrera != null ? "Editar Carrera" : "Registrar Carrera"}</h2>
    <form action="${pageContext.request.contextPath}/CarreraControlador" method="post">
        <c:if test="${carrera != null}">
            <input type="hidden" name="id" value="${carrera.id}" />
        </c:if>

        <div class="mb-3">
            <label>Nombre</label>
            <input type="text" class="form-control" name="nombre" value="${carrera.nombre}">
        </div>

        <div class="mb-3">
            <label>Código</label>
            <input type="text" class="form-control" name="codigo" value="${carrera.codigo}">
        </div>

        <div class="mb-3">
            <label>Facultad</label>
            <input type="text" class="form-control" name="facultad" value="${carrera.facultad}">
        </div>

        <div class="mb-3">
            <label>Nivel</label>
            <select name="nivel" class="form-select">
                <option ${carrera.nivel == 'Técnico' ? 'selected' : ''}>Técnico</option>
                <option ${carrera.nivel == 'Licenciatura' ? 'selected' : ''}>Licenciatura</option>
                <option ${carrera.nivel == 'Maestría' ? 'selected' : ''}>Maestría</option>
            </select>
        </div>

        <div class="mb-3">
            <label>Modalidades</label><br>
            <input type="checkbox" name="modalidades" value="Presencial"
                   <c:if test="${carrera.modalidades contains 'Presencial'}">checked</c:if>> Presencial
            <input type="checkbox" name="modalidades" value="Virtual"
                   <c:if test="${carrera.modalidades contains 'Virtual'}">checked</c:if>> Virtual
            <input type="checkbox" name="modalidades" value="Semipresencial"
                   <c:if test="${carrera.modalidades contains 'Semipresencial'}">checked</c:if>> Semipresencial
        </div>

        <div class="mb-3">
            <label>Estado</label><br>
            <input type="checkbox" name="estadoActiva" <c:if test="${carrera.estadoActiva}">checked</c:if>> Activa
        </div>

        <div class="mb-3">
            <label>Descripción</label>
            <textarea name="descripcion" class="form-control">${carrera.descripcion}</textarea>
        </div>

        <button type="submit" class="btn btn-primary">Guardar</button>
        <a href="${pageContext.request.contextPath}/CarreraControlador" class="btn btn-secondary">Cancelar</a>
    </form>
</div>

<jsp:include page="/templates/footer.jsp" />

</body>
</html>
