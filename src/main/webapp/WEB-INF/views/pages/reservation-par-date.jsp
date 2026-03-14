<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Réservations du ${dateRecherche}</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        .voiture-card { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; background-color: #f9f9f9; }
        .search-info { background-color: #e3f2fd; padding: 15px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #bbdefb; }
        .no-result { background-color: #f8d7da; color: #721c24; padding: 15px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #f5c6cb; }
        h1 { color: #333; }
        h2 { color: #666; }
        ul { list-style-type: none; padding: 0; }
        li { margin: 5px 0; }
    </style>
</head>
<body>
    <h1>Réservations du : <span style="color: #007bff;">${dateRecherche}</span></h1>
    
    <!-- Bouton de retour -->
    <div style="margin-bottom: 20px;">
        <a href="/reservation" style="display: inline-block; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 4px;">🔙 Retour à la liste complète</a>
        <a href="/reservation/formulaire" style="display: inline-block; padding: 10px 20px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; margin-left: 10px;">➕ Ajouter une réservation</a>
    </div>
    
    <!-- Message de recherche -->
    <div class="search-info">
        <strong>🔍 Résultats de recherche pour le ${dateRecherche}</strong>
    </div>
    
    <!-- Liste des hôtels trouvés -->
    <c:if test="${empty reservations or reservations.size() == 0}">
        <div class="no-result">
            <strong>❌ Aucune réservation trouvée pour le ${dateRecherche}</strong>
            <p>Voulez-vous <a href="/reservation/formulaire">ajouter une réservation</a> pour cette date ?</p>
        </div>
    </c:if>
    
    <c:forEach var="reservation" items="${reservations}" varStatus="iterStat">
        <div class="voiture-card">
            <h2>📅 Réservation ${iterStat.count}</h2>
            <ul>
                <li><strong>Nom:</strong> ${reservation.nom}</li>
                <li><strong>Prénom:</strong> ${reservation.prenom}</li>
                <li><strong>id_hotel:</strong> ${reservation.hotel.id}</li>
                <li><strong>Date d'arrivée:</strong> ${reservation.dateHeureArrivee}</li>
                <li><strong>Nombre de places:</strong> ${reservation.nombrePlace}</li>
            </ul>
        </div>
    </c:forEach>
    
    <!-- Bouton pour nouvelle recherche -->
    <div style="margin-top: 30px; text-align: center;">
        <p>Rechercher une autre date :</p>
        <form action="/reservation/date" method="get" style="margin-top: 10px;">
            <input type="date" name="date" placeholder="Entrez une date..." required style="padding: 8px; margin-right: 10px; border: 1px solid #ddd; border-radius: 4px;">
            <button type="submit" style="background-color: #007bff; color: white; padding: 8px 20px; border: none; border-radius: 4px; cursor: pointer;">🔍 Rechercher</button>
        </form>
    </div>
</body>
</html>
