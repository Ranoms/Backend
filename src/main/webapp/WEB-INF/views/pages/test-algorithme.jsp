<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Test Algorithme Direct</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .section { margin-bottom: 30px; border: 1px solid #ddd; padding: 20px; border-radius: 8px; }
        .section h2 { color: #2c3e50; border-bottom: 2px solid #3498db; padding-bottom: 10px; }
        .test-item { padding: 15px; margin: 10px 0; background: #f8f9fa; border-radius: 5px; }
        .success { color: #27ae60; }
        .error { color: #e74c3c; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #f2f2f2; font-weight: bold; }
        .resultat { background: #e8f5e8; padding: 15px; border-radius: 5px; margin: 10px 0; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🧮 Test Algorithme Direct</h1>
        
        <div class="section">
            <h2>📊 Étape 1 : Exécuter l'algorithme directement</h2>
            <div class="test-item">
                <form action="/reservation/traitement" method="get">
                    <button type="submit" style="background: #3498db; color: white; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer;">
                        ▶️ Lancer le traitement des réservations
                    </button>
                </form>
            </div>
        </div>

        <c:if test="${not empty resultats}">
            <div class="section">
                <h2>📊 Résultats du traitement</h2>
                <div class="resultat">
                    <h3>✅ ${totalGroupes} groupe(s) traité(s)</h3>
                    <p><strong>Date:</strong> ${dateTraitement}</p>
                    <p><strong>Algorithme:</strong> Groupement par intervalle de 30 minutes (TA) avec optimisation des véhicules</p>
                </div>
            </div>
        </c:if>

        <c:if test="${not empty erreur}">
            <div class="section">
                <h2>❌ Erreur rencontrée</h2>
                <div class="test-item error">
                    ${erreur}
                </div>
            </div>
        </c:if>
    </div>
</body>
</html>
