<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Debug Réservations</title>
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
        .reservation-item { margin: 10px 0; padding: 10px; border-left: 4px solid #3498db; background: #f9f9f9; }
    </style>
</head>
<body>
    <div class="container">
        <h1>🔍 Debug des Réservations</h1>
        
        <div class="stats">
            <h3>📊 Statistiques</h3>
            <p><strong>Date recherchée:</strong> ${dateRecherche}</p>
            <p><strong>Total réservations en base:</strong> ${totalReservations}</p>
            <p><strong>Réservations du jour:</strong> ${reservationsDuJourCount}</p>
        </div>

        <div class="section">
            <h2>📅 Réservations du ${dateRecherche}</h2>
            <c:choose>
                <c:when test="${empty reservationsDuJour}">
                    <p style="color: #e74c3c; font-style: italic;">Aucune réservation trouvée pour cette date</p>
                </c:when>
                <c:otherwise>
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Nom</th>
                                <th>Prénom</th>
                                <th>Hôtel</th>
                                <th>Date/Heure</th>
                                <th>Places</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="reservation" items="${reservationsDuJour}">
                                <tr class="highlight">
                                    <td>${reservation.id}</td>
                                    <td>${reservation.nom}</td>
                                    <td>${reservation.prenom}</td>
                                    <td>${reservation.hotel.nom}</td>
                                    <td>${reservation.dateHeureArrivee}</td>
                                    <td>${reservation.nombrePlace}</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="section">
            <h2>📋 Toutes les réservations en base</h2>
            <c:choose>
                <c:when test="${empty toutesReservations}">
                    <p style="color: #e74c3c; font-style: italic;">Aucune réservation en base</p>
                </c:when>
                <c:otherwise>
                    <c:forEach var="reservation" items="${toutesReservations}">
                        <div class="reservation-item">
                            <strong>ID ${reservation.id}:</strong> ${reservation.nom} ${reservation.prenom} 
                            - ${reservation.nombrePlace} place(s) 
                            - Hôtel: ${reservation.hotel.nom} 
                            - ${reservation.dateHeureArrivee}
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>

        <div style="text-align: center; margin-top: 30px;">
            <a href="/reservation/traitement" style="background: #3498db; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px;">▶️ Lancer le traitement</a>
            <a href="/reservation" style="background: #27ae60; color: white; padding: 10px 20px; text-decoration: none; border-radius: 5px; margin-left: 10px;">📝 Retour aux réservations</a>
        </div>
    </div>
</body>
</html>
