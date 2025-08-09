<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<h2>
    <c:choose>
        <c:when test="${not empty carrera}">Editar Carrera</c:when>
        <c:otherwise>Registrar Carrera</c:otherwise>
    </c:choose>
</h2>

<form action="${pageContext.request.contextPath}/CarreraControlador" method="post">

    <input type="hidden" name="id" value="${carrera.id != null ? carrera.id : ''}" />

    <div class="mb-3">
        <label class="form-label">Nombre:</label>
        <input type="text" name="nombre" value="${carrera.nombre != null ? carrera.nombre : ''}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Código:</label>
        <input type="text" name="codigo" value="${carrera.codigo != null ? carrera.codigo : ''}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Facultad:</label>
        <input type="text" name="facultad" value="${carrera.facultad != null ? carrera.facultad : ''}" class="form-control" required>
    </div>

    <div class="mb-3">
        <label class="form-label">Nivel:</label>
        <select name="nivel" class="form-select">
            <option value="Técnico" <c:if test="${carrera.nivel == 'Técnico'}">selected</c:if>>Técnico</option>
            <option value="Licenciatura" <c:if test="${carrera.nivel == 'Licenciatura'}">selected</c:if>>Licenciatura</option>
            <option value="Maestría" <c:if test="${carrera.nivel == 'Maestría'}">selected</c:if>>Maestría</option>
        </select>
    </div>

    <div class="mb-3">
        <label class="form-label">Modalidades:</label><br>
        <div class="form-check form-check-inline">
            <input type="checkbox" class="form-check-input" id="modalidadPresencial" name="modalidades" value="Presencial"
                   <c:if test="${carrera != null && carrera.modalidades != null && carrera.modalidades.contains('Presencial')}">checked</c:if>>
            <label class="form-check-label" for="modalidadPresencial">Presencial</label>
        </div>
        <div class="form-check form-check-inline">
            <input type="checkbox" class="form-check-input" id="modalidadVirtual" name="modalidades" value="Virtual"
                   <c:if test="${carrera != null && carrera.modalidades != null && carrera.modalidades.contains('Virtual')}">checked</c:if>>
            <label class="form-check-label" for="modalidadVirtual">Virtual</label>
        </div>
        <div class="form-check form-check-inline">
            <input type="checkbox" class="form-check-input" id="modalidadSemi" name="modalidades" value="Semipresencial"
                   <c:if test="${carrera != null && carrera.modalidades != null && carrera.modalidades.contains('Semipresencial')}">checked</c:if>>
            <label class="form-check-label" for="modalidadSemi">Semipresencial</label>
        </div>
    </div>

    <div class="mb-3 form-check">
        <input type="checkbox" class="form-check-input" id="estadoActiva" name="estadoActiva"
               <c:if test="${carrera != null && carrera.estadoActiva}">checked</c:if>>
        <label class="form-check-label" for="estadoActiva">Estado Activa</label>
    </div>

    <div class="mb-3">
        <label class="form-label">Descripción:</label>
        <textarea name="descripcion" class="form-control" rows="4">${carrera.descripcion != null ? carrera.descripcion : ''}</textarea>
    </div>

    <button type="submit" class="btn btn-primary">Guardar</button>
</form>



