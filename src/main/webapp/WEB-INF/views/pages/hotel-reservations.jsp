<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<html>
<head>
    <title>Réservations de l'Hôtel ${hotel.nom}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        .hotel-info { border: 2px solid #007bff; padding: 20px; margin: 20px 0; border-radius: 8px; background-color: #e7f3ff; }
        .reservation-card { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; background-color: #f9f9f9; }
        h1 { color: #333; }
        h2 { color: #007bff; }
        h3 { color: #666; }
        ul { list-style-type: none; padding: 0; }
        li { margin: 8px 0; }
        .back-link { display: inline-block; padding: 10px 20px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; margin-bottom: 20px; }
        .no-reservations { color: #666; font-style: italic; font-size: 16px; }
        .reservation-count { background-color: #28a745; color: white; padding: 4px 8px; border-radius: 12px; font-size: 12px; }
    </style>
</head>
<body>
    <h1>Réservations de l'Hôtel: ${hotel.nom}</h1>
    
    <!-- Lien de retour -->
    <a href="/hotel/reservation" class="back-link">← Retour à tous les hôtels</a>
    
    <!-- Informations sur l'hôtel -->
    <div class="hotel-info">
        <h2>Informations sur l'hôtel</h2>
        <ul>
            <li><strong>ID:</strong> ${hotel.id}</li>
            <li><strong>Nom:</strong> ${hotel.nom}</li>
            <li><strong>Lieu:</strong> ${hotel.lieu}</li>
            <li><strong>Distance de l'aéroport:</strong> ${hotel.distance_from_aeroport} km</li>
            <li><strong>Nombre de réservations:</strong> <span class="reservation-count">${hotel.reservations.size()}</span></li>
        </ul>
    </div>
    
    <!-- Liste des réservations -->
    <h2>Liste des Réservations</h2>
    
    <c:if test="${empty hotel.reservations or hotel.reservations.size() == 0}">
        <div style="background-color: #fff3cd; color: #856404; padding: 15px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #ffeaa7;">
            <p class="no-reservations">📅 Cet hôtel n'a aucune réservation pour le moment.</p>
        </div>
    </c:if>
    
    <c:forEach var="reservation" items="${hotel.reservations}" varStatus="reservStat">
        <div class="reservation-card">
            <h3>📋 Réservation ${reservStat.count}</h3>
            <ul>
                <li><strong>ID Réservation:</strong> ${reservation.id}</li>
                <li><strong>Client:</strong> ${reservation.nom} ${reservation.prenom}</li>
                <li><strong>Nombre de places:</strong> ${reservation.nombrePlace} personne(s)</li>
                <li><strong>Date et heure d'arrivée:</strong> 
                    <fmt:formatDate value="${reservation.dateHeureArrivee}" pattern="dd/MM/yyyy à HH:mm"/>
                </li>
                <li><strong>ID de l'hôtel:</strong> ${reservation.hotel.id}</li>
            </ul>
        </div>
    </c:forEach>
    
    <!-- Actions supplémentaires -->
    <div style="margin-top: 30px; padding: 20px; background-color: #f8f9fa; border-radius: 5px;">
        <h3>Actions rapides</h3>
        <div style="margin-top: 10px;">
            <a href="/hotel" style="display: inline-block; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 4px; margin-right: 10px;">
                🏨 Liste des hôtels
            </a>
            <a href="/hotel/formulaire" style="display: inline-block; padding: 10px 20px; background-color: #17a2b8; color: white; text-decoration: none; border-radius: 4px; margin-right: 10px;">
                ➕ Ajouter un hôtel
            </a>
            <a href="/hotel/reservation" style="display: inline-block; padding: 10px 20px; background-color: #28a745; color: white; text-decoration: none; border-radius: 4px;">
                📊 Tous les hôtels avec réservations
            </a>
        </div>
    </div>
    
    <br>
</body>
</html>
