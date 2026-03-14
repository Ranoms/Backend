<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Liste des Hotels</title>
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
    <h1>Liste des Hotels</h1>
    
    <!-- Boutons d'action -->
    <div style="margin-bottom: 20px;">
        <a href="/hotel/formulaire" style="display: inline-block; padding: 12px 24px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; font-weight: bold; margin-right: 10px;">➕ Ajouter un hôtel</a>
    </div>

     <!-- Formulaire d'ajout de voiture -->
    <div class="hotel-card" style="background-color: #e8f5e8;">
        <h2>Ajouter un nouveau hotel</h2>
        <form action="/hotel" method="post">
            <div style="margin-bottom: 10px;">
                <label for="nom"><strong>nom:</strong></label>
                <input type="text" id="nom" name="nom" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="distance_from_aeroport"><strong>Distance from aeroport:</strong></label>
                <input type="number" id="distance_from_aeroport" name="distance_from_aeroport" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="lieu"><strong>Lieu:</strong></label>
                <input type="text" id="lieu" name="lieu" required style="margin-left: 10px; padding: 5px;">
            </div>
            <button type="submit" style="background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer;">Ajouter l'hotel</button>
        </form>
    </div>
    
    <!-- Liste des hôtels -->
    <c:forEach var="hotel" items="${hotels}" varStatus="iterStat">
        <div class="voiture-card">
            <h2>Hotel ${iterStat.count}</h2>
            <ul>
                <li><strong>nom:</strong> ${hotel.nom}</li>
                <li><strong>distance_from_aeroport:</strong> ${hotel.distance_from_aeroport}</li>
                <li><strong>Lieu:</strong> ${hotel.lieu}</li>
            </ul>
        </div>
    </c:forEach>
</body>
</html>
