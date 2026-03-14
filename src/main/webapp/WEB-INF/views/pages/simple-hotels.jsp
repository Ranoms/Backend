<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Hotels Simple</title>
</head>
<body>
    <h1>Liste des Hotels</h1>
    
    <c:if test="${empty hotels}">
        <p>Aucun hôtel trouvé</p>
    </c:if>
    
    <c:if test="${not empty hotels}">
        <p>Nombre d'hôtels: ${hotels.size()}</p>
        <c:forEach var="hotel" items="${hotels}">
            <div>
                <h2>${hotel.nom}</h2>
                <p>ID: ${hotel.id}</p>
                <p>Lieu: ${hotel.lieu}</p>
            </div>
        </c:forEach>
    </c:if>
</body>
</html>
