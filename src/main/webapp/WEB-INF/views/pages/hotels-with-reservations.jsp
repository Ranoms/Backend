<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
    <title>Hotels avec Réservations</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        .hotel-card { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; background-color: #f9f9f9; }
        .reservation-card { border: 1px solid #ccc; padding: 10px; margin: 5px 0; border-radius: 3px; background-color: #f0f0f0; }
        h1 { color: #333; }
        h2 { color: #666; }
        h3 { color: #888; }
        ul { list-style-type: none; padding: 0; }
        li { margin: 5px 0; }
        .back-link { display: inline-block; padding: 10px 20px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; margin-bottom: 20px; }
        .no-reservations { color: #666; font-style: italic; }
    </style>
</head>
<body>
    <h1>Liste des Hotels avec leurs Réservations</h1>
    
    <!-- Lien de retour -->
    <a href="/hotel" class="back-link">← Retour à la liste des hôtels</a>
    
    <!-- Liste des hôtels -->
    <c:if test="${empty hotels or hotels.size() == 0}">
        <div style="background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #f5c6cb;">
            <strong>Aucun hôtel trouvé !</strong>
        </div>
    </c:if>
    
    <c:forEach var="hotel" items="${hotels}" varStatus="iterStat">
        <div class="hotel-card">
            <h2>Hotel ${iterStat.count}: ${hotel.nom}</h2>
            <ul>
                <li><strong>ID:</strong> ${hotel.id}</li>
                <li><strong>Lieu:</strong> ${hotel.lieu}</li>
                <li><strong>Distance de l'aéroport:</strong> ${hotel.distance_from_aeroport} km</li>
                <li><strong>Nombre de réservations:</strong> ${hotel.reservations != null ? hotel.reservations.size() : 0}</li>
            </ul>
            
            <!-- Lien vers les détails de cet hôtel -->
            <div style="margin-top: 10px;">
                <a href="/hotel/reservation/${hotel.id}" style="display: inline-block; padding: 8px 16px; background-color: #28a745; color: white; text-decoration: none; border-radius: 3px; font-size: 12px;">
                    Voir les détails
                </a>
            </div>
        </div>
    </c:forEach>
    
    <br>
</body>
</html>
