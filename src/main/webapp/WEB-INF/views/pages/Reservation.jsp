<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Liste des reservations</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        .voiture-card { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; background-color: #f9f9f9; }
        .json-container { background-color: #f4f4f4; padding: 20px; border-radius: 5px; white-space: pre-wrap; font-family: monospace; margin: 20px 0; }
        h1 { color: #333; }
        h2 { color: #666; }
        ul { list-style-type: none; padding: 0; }
        li { margin: 5px 0; }
    </style>
</head>
<body>
    <h1>Liste des Reservations</h1>
    
    <!-- Message de confirmation -->
    <c:if test="${not empty message}">
        <div style="background-color: #d4edda; color: #155724; padding: 10px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #c3e6cb;">
            <strong>${message}</strong>
        </div>
    </c:if>
    
    <!-- Bouton pour ajouter une voiture -->
    <div style="margin-bottom: 20px;">
        <a href="/reservation/formulaire" style="display: inline-block; padding: 12px 24px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; font-weight: bold;">➕ Ajouter une nouvelle reservation</a>
        <a href="/reservation/date" style="display: inline-block; padding: 12px 24px; background-color: #ffbd07; color: white; text-decoration: none; border-radius: 4px; font-weight: bold;"> recherche par lieu</a>
    </div>
    
    <!-- Liste des reservations -->
    <c:if test="${empty reservations or reservations.size() == 0}">
        <div style="background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #f5c6cb;">
            <strong>Aucune reservation trouvée. Cliquez sur le bouton ci-dessus pour ajouter votre première reservation !</strong>
        </div>
    </c:if>
    
    <c:forEach var="reservation" items="${reservations}" varStatus="iterStat">
        <div class="voiture-card">
            <h2>Reservation ${iterStat.count}</h2>
            <ul>
                <li><strong>Nom:</strong> ${reservation.nom}</li>
                <li><strong>Prénom:</strong> ${reservation.prenom}</li>
                <li><strong>ID Hotel:</strong> ${reservation.hotel.id}</li>
                <li><strong>Date et heure d'arrivée:</strong> ${reservation.dateHeureArrivee}</li>
                <li><strong>Nombre de places:</strong> ${reservation.nombrePlace}</li>
            </ul>
        </div>
    </c:forEach>
    
    <br>
</body>
</html>
