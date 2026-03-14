<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Test Réservations</title>
</head>
<body>
    <h1>Test - Liste des Hotels</h1>
    
    <c:if test="${empty hotels or hotels.size() == 0}">
        <p>Aucun hôtel trouvé !</p>
    </c:if>
    
    <c:forEach var="hotel" items="${hotels}" varStatus="iterStat">
        <div>
            <h2>Hotel ${iterStat.count}: ${hotel.nom}</h2>
            <p>ID: ${hotel.id}</p>
            <p>Lieu: ${hotel.lieu}</p>
            <p>Nombre de réservations: ${hotel.reservations.size()}</p>
        </div>
    </c:forEach>
</body>
</html>
