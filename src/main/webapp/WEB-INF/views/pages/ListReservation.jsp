<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Liste des Reservations</title>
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
    
    <!-- Bouton de retour -->
    <div style="margin-bottom: 20px;">
        <a href="/reservation" style="display: inline-block; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 4px;">🔙 Retour à la liste</a>
    </div>
    
     <!-- Formulaire d'ajout de voiture -->
    <div class="voiture-card" style="background-color: #e8f5e8;">
        <h2>Ajouter une nouvelle voiture</h2>
        <form action="/reservation" method="post">
            <div style="margin-bottom: 10px;">
                <label for="nom"><strong>Nom:</strong></label>
                <input type="text" id="nom" name="nom" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="prenom"><strong>Prénom:</strong></label>
                <input type="text" id="prenom" name="prenom" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="id_hotel"><strong>id_hotel:</strong></label>
                <input type="number" id="id_hotel" name="id_hotel" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="dateHeureArrivee"><strong>Date et heure d'arrivée:</strong></label>
                <input type="datetime-local" id="dateHeureArrivee" name="dateHeureArrivee" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="nombrePlace"><strong>Nombre de places:</strong></label>
                <input type="number" id="nombrePlace" name="nombrePlace" required style="margin-left: 10px; padding: 5px;">
            </div>
            <button type="submit" style="background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer;">Ajouter la voiture</button>
        </form>
    </div>
    
    <c:forEach var="reservation" items="${reservations}" varStatus="iterStat">
        <div class="reservation-card">
            <h2>Reservation ${iterStat.count}</h2>
            <ul>
                <li><strong>Nom:</strong> ${reservation.nom}</li>
                <li><strong>Prénom:</strong> ${reservation.prenom}</li>
                <li><strong>id_hotel:</strong> ${reservation.hotel.id}</li>
                <li><strong>Date et heure d'arrivée:</strong> ${reservation.dateHeureArrivee}</li>
                <li><strong>Nombre de places:</strong> ${reservation.nombrePlace}</li>
            </ul>
        </div>
    </c:forEach>
</body>
</html>