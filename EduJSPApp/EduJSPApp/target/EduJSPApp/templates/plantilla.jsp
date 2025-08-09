<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>EduJSPApp</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
</head>
<body>

<div class="container-fluid">
    <div class="row">

        <!-- Menú lateral -->
        <div class="col-2 bg-light vh-100 p-0">
            <jsp:include page="/templates/menu.jsp" />
        </div>

        <!-- Contenido principal -->
        <div class="col-10 p-4">
            <jsp:include page="${vista}" />
        </div>

    </div>
</div>

<!-- Footer -->
<jsp:include page="/templates/footer.jsp" />

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>