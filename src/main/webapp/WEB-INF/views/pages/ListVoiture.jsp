<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Liste des Voitures</title>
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
    <h1>Liste des Voitures</h1>
    
    <!-- Bouton de retour -->
    <div style="margin-bottom: 20px;">
        <a href="/voiture" style="display: inline-block; padding: 10px 20px; background-color: #6c757d; color: white; text-decoration: none; border-radius: 4px;">🔙 Retour à la liste</a>
    </div>
    
     <!-- Formulaire d'ajout de voiture -->
    <div class="voiture-card" style="background-color: #e8f5e8;">
        <h2>Ajouter une nouvelle voiture</h2>
        <form action="/voiture" method="post">
            <div style="margin-bottom: 10px;">
                <label for="marque"><strong>Marque:</strong></label>
                <input type="text" id="marque" name="marque" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="nbplaces"><strong>Nombre de places:</strong></label>
                <input type="number" id="nbplaces" name="nbplaces" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="type"><strong>Type:</strong></label>
                <input type="text" id="type" name="type" required style="margin-left: 10px; padding: 5px;">
            </div>
            <div style="margin-bottom: 10px;">
                <label for="vitessemoyenne"><strong>Vitesse moyenne (km/h):</strong></label>
                <input type="number" id="vitessemoyenne" name="vitessemoyenne" required style="margin-left: 10px; padding: 5px;">
            </div>
            <button type="submit" style="background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer;">Ajouter la voiture</button>
        </form>
    </div>
    
    <c:forEach var="voiture" items="${voitures}" varStatus="iterStat">
        <div class="voiture-card">
            <h2>Voiture ${iterStat.count}</h2>
            <ul>
                <li><strong>Marque:</strong> ${voiture.marque}</li>
                <li><strong>Nombre de places:</strong> ${voiture.nbplaces}</li>
                <li><strong>Type:</strong> ${voiture.type}</li>
                <li><strong>Vitesse moyenne:</strong> ${voiture.vitessemoyenne} km/h</li>
            </ul>
        </div>
    </c:forEach>
</body>
</html>