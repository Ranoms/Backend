<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Hôtels à ${lieuRecherche}</title>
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
    <h1>Hôtels trouvés à : <span style="color: #007bff;">${lieuRecherche}</span></h1>
    
    <!-- Bouton de retour -->
    <div style="margin-bottom: 20px;">
        <a href="/hotel" style="display: inline-block; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 4px;">🔙 Retour à la liste complète</a>
        <a href="/hotel/formulaire" style="display: inline-block; padding: 10px 20px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; margin-left: 10px;">➕ Ajouter un hôtel</a>
    </div>
    
    <!-- Message de recherche -->
    <div class="search-info">
        <strong>🔍 Résultats de recherche pour "${lieuRecherche}"</strong>
    </div>
    
    <!-- Liste des hôtels trouvés -->
    <c:if test="${empty hotels or hotels.size() == 0}">
        <div class="no-result">
            <strong>❌ Aucun hôtel trouvé à "${lieuRecherche}"</strong>
            <p>Voulez-vous <a href="/hotel/formulaire">ajouter un hôtel</a> à cet endroit ?</p>
        </div>
    </c:if>
    
    <c:forEach var="hotel" items="${hotels}" varStatus="iterStat">
        <div class="voiture-card">
            <h2>🏨 Hotel ${iterStat.count}</h2>
            <ul>
                <li><strong>Nom:</strong> ${hotel.nom}</li>
                <li><strong>Distance de l'aéroport:</strong> ${hotel.distance_from_aeroport} km</li>
                <li><strong>Lieu:</strong> ${hotel.lieu}</li>
            </ul>
        </div>
    </c:forEach>
    
    <!-- Bouton pour nouvelle recherche -->
    <div style="margin-top: 30px; text-align: center;">
        <p>Rechercher un autre lieu :</p>
        <form action="/hotel/lieu" method="get" style="margin-top: 10px;">
            <input type="text" name="lieu" placeholder="Entrez un lieu..." required style="padding: 8px; margin-right: 10px; border: 1px solid #ddd; border-radius: 4px;">
            <button type="submit" style="background-color: #007bff; color: white; padding: 8px 20px; border: none; border-radius: 4px; cursor: pointer;">🔍 Rechercher</button>
        </form>
    </div>
</body>
</html>
