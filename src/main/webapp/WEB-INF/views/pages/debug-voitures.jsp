<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Debug Voitures</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 1200px; margin: 0 auto; }
        .section { margin-bottom: 30px; border: 1px solid #ddd; padding: 20px; border-radius: 8px; }
        .section h2 { color: #2c3e50; border-bottom: 2px solid #3498db; padding-bottom: 10px; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: left; }
        th { background-color: #f2f2f2; font-weight: bold; }
        .highlight { background-color: #e8f5e8; }
        .stats { background: #f8f9fa; padding: 15px; border-radius: 5px; margin: 10px 0; }
        .voiture-item { margin: 10px 0; padding: 10px; border-left: 4px solid #3498db; background: #f9f9f9; }
        .error { color: #e74c3c; background: #ffebee; padding: 10px; border-radius: 5px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚗 Debug des Voitures</h1>
        
        <div class="stats">
            <h3>📊 Statistiques</h3>
            <p><strong>Total voitures en base:</strong> ${totalVoitures}</p>
            <p><strong>Voitures disponibles:</strong> ${voituresDisponiblesCount}</p>
            <p><strong>Voitures avec carburant null:</strong> ${voituresSansCarburantCount}</p>
        </div>

        <div class="section">
            <h2>📋 Toutes les voitures</h2>
            <c:choose>
                <c:when test="${empty voitures}">
                    <p style="color: #e74c3c; font-style: italic;">Aucune voiture en base</p>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Marque</th>
                                <th>Places</th>
                                <th>Carburant</th>
                                <th>Type</th>
                                <th>Disponible</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="voiture" items="${voitures}">
                                <tr class="${voiture.disponible ? 'highlight' : ''}">
                                    <td>${voiture.id}</td>
                                    <td>${voiture.marque}</td>
                                    <td>${voiture.nbplaces}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${voiture.carburant != null}">
                                                ${voiture.carburant.type}
                                            </c:when>
                                            <c:otherwise>
                                                <span style="color: red; font-weight: bold;">NULL</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>${voiture.vitessemoyenne} km/h</td>
                                    <td>${voiture.disponible ? 'Oui' : 'Non'}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>

        <div style="text-align: center; margin-top: 30px;">
            <a href="/reservation/traitement" style="background: #3498db; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px;">▶️ Lancer le traitement</a>
            <a href="/voiture" style="background: #27ae60; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px; margin-left: 10px;">🚗 Voir les voitures</a>
        </div>
    </div>
</body>
</html>
