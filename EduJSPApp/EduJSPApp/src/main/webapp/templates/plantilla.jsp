<%@ page contentType="text/html;charset=UTF-8" pageEncoding="utf-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <jsp:include page="/templates/head.jsp" />
</head>
<body>
<div class="container-fluid">
    <div class="row">
        <!-- Menú lateral izquierdo -->
        <div class="col-2 bg-light vh-100 p-0">
            <jsp:include page="/templates/menu.jsp" />
        </div>

        <!-- Contenido principal dinámico -->
        <div class="col-10 p-4">
            <c:if test="${not empty vista}">
                <jsp:include page="${vista}" />
            </c:if>

        </div>
    </div>
</div>

<!-- Pie de página -->
<jsp:include page="/templates/footer.jsp" />
</body>
</html>
