<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Traitement des Réservations - Algorithme d'Optimisation</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background-color: #f5f5f5;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h1 {
            color: #2c3e50;
            text-align: center;
            margin-bottom: 30px;
            border-bottom: 3px solid #3498db;
            padding-bottom: 15px;
        }
        .header-info {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 30px;
            text-align: center;
        }
        .groupe {
            border: 2px solid #ddd;
            border-radius: 8px;
            margin-bottom: 25px;
            background: #fafafa;
            overflow: hidden;
        }
        .groupe-header {
            background: #34495e;
            color: white;
            padding: 15px 20px;
            font-weight: bold;
            font-size: 16px;
        }
        .groupe-content {
            padding: 20px;
        }
        .reservation {
            background: white;
            border-left: 4px solid #3498db;
            padding: 15px;
            margin-bottom: 10px;
            border-radius: 4px;
            box-shadow: 0 1px 3px rgba(0,0,0,0.1);
        }
        .reservation-header {
            font-weight: bold;
            color: #2c3e50;
            margin-bottom: 8px;
        }
        .reservation-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 10px;
            font-size: 14px;
        }
        .detail-item {
            display: flex;
            justify-content: space-between;
        }
        .detail-label {
            font-weight: 600;
            color: #7f8c8d;
        }
        .detail-value {
            color: #2c3e50;
        }
        .voiture-assigned {
            background: #d5f4e6;
            border: 2px solid #27ae60;
            border-radius: 6px;
            padding: 15px;
            margin-top: 15px;
        }
        .voiture-assigned h4 {
            color: #27ae60;
            margin: 0 0 10px 0;
        }
        .statut-groupe {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            text-transform: uppercase;
        }
        .statut-groupe-ensemble {
            background: #27ae60;
            color: white;
        }
        .statut-groupe-individuel {
            background: #e67e22;
            color: white;
        }
        .statut-assigne {
            background: #27ae60;
            color: white;
        }
        .statut-aucun-vehicule {
            background: #e74c3c;
            color: white;
        }
        .total-passagers {
            background: #3498db;
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-weight: bold;
            display: inline-block;
            margin-bottom: 15px;
        }
        .navigation {
            text-align: center;
            margin-bottom: 30px;
        }
        .navigation a {
            display: inline-block;
            margin: 0 10px;
            padding: 10px 20px;
            background: #3498db;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            transition: background-color 0.3s;
        }
        .navigation a:hover {
            background: #2980b9;
        }
        .traitement-individuel {
            background: #fff3cd;
            border: 1px solid #ffeaa7;
            border-radius: 6px;
            padding: 15px;
            margin-top: 10px;
        }
        .traitement-individuel h5 {
            color: #f39c12;
            margin: 0 0 10px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚗 Traitement Intelligent des Réservations</h1>
        
        <div class="navigation">
            <a href="/reservation">← Retour aux Réservations</a>
            <a href="/reservation/traitement">Rafraîchir</a>
        </div>
        
        <div class="header-info">
            <h2>Résultats du ${dateTraitement}</h2>
            <p><strong>${totalGroupes} groupe(s) traité(s)</strong></p>
            <p>Algorithme : Groupement par intervalle de 30 minutes (TA) avec optimisation des véhicules</p>
        </div>

        <c:forEach var="groupe" items="${resultats}" varStatus="status">
            <div class="groupe">
                <div class="groupe-header">
                    Groupe ${status.index + 1} - 
                    <c:choose>
                        <c:when test="${groupe.statut == 'GROUPE_ENSEMBLE'}">
                            <span class="statut-groupe statut-groupe-ensemble">Traité ensemble</span>
                        </c:when>
                        <c:otherwise>
                            <span class="statut-groupe statut-groupe-individuel">Traitement individuel</span>
                        </c:otherwise>
                    </c:choose>
                </div>
                
                <div class="groupe-content">
                    <div class="total-passagers">
                        👥 ${groupe.totalPassagers} passager(s) au total
                    </div>
                    
                    <!-- Afficher les réservations du groupe -->
                    <c:forEach var="reservation" items="${groupe.reservations}">
                        <div class="reservation">
                            <div class="reservation-header">
                                📋 Réservation #${reservation.id} - ${reservation.nom} ${reservation.prenom}
                            </div>
                            <div class="reservation-details">
                                <div class="detail-item">
                                    <span class="detail-label">Hôtel:</span>
                                    <span class="detail-value">${reservation.hotel.nom}</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Date/Heure:</span>
                                    <span class="detail-value">${reservation.dateHeureArrivee}</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Places:</span>
                                    <span class="detail-value">${reservation.nombrePlace}</span>
                                </div>
                                <div class="detail-item">
                                    <span class="detail-label">Distance:</span>
                                    <span class="detail-value">${reservation.hotel.distanceFromAeroport} km</span>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                    
                    <!-- Afficher le résultat du traitement -->
                    <c:choose>
                        <c:when test="${groupe.statut == 'GROUPE_ENSEMBLE'}">
                            <div class="voiture-assigned">
                                <h4>✅ Véhicule assigné pour tout le groupe</h4>
                                <div class="reservation-details">
                                    <div class="detail-item">
                                        <span class="detail-label">Véhicule:</span>
                                        <span class="detail-value">${groupe.voitureAssignee.marque} (${groupe.voitureAssignee.nbplaces} places)</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">Type:</span>
                                        <span class="detail-value">${groupe.voitureAssignee.carburant ne null ? groupe.voitureAssignee.carburant.type : 'Non défini'}</span>
                                    </div>
                                    <div class="detail-item">
                                        <span class="detail-label">Vitesse moyenne:</span>
                                        <span class="detail-value">${groupe.voitureAssignee.vitessemoyenne} km/h</span>
                                    </div>
                                </div>
                            </div>
                        </c:when>
                        
                        <c:otherwise>
                            <!-- Traitement individuel -->
                            <div class="traitement-individuel">
                                <h5>🔄 Traitement individuel des réservations</h5>
                                <c:forEach var="traitement" items="${groupe.traitementsIndividuels}">
                                    <div class="reservation" style="margin-top: 10px;">
                                        <div class="reservation-header">
                                            ${traitement.reservation.nom} ${traitement.reservation.prenom} (${traitement.reservation.nombrePlace} places)
                                        </div>
                                        <c:choose>
                                            <c:when test="${traitement.statut == 'ASSIGNE'}">
                                                <div class="voiture-assigned">
                                                    <h4>✅ Véhicule assigné</h4>
                                                    <div class="reservation-details">
                                                        <div class="detail-item">
                                                            <span class="detail-label">Véhicule:</span>
                                                            <span class="detail-value">${traitement.voitureAssignee.marque} (${traitement.voitureAssignee.nbplaces} places)</span>
                                                        </div>
                                                        <div class="detail-item">
                                                            <span class="detail-label">Type:</span>
                                                            <span class="detail-value">${traitement.voitureAssignee.carburant ne null ? traitement.voitureAssignee.carburant.type : 'Non défini'}</span>
                                                        </div>
                                                    </div>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <div style="background: #ffebee; border: 1px solid #ffcdd2; padding: 10px; border-radius: 4px;">
                                                    <span class="statut-groupe statut-aucun-vehicule">❌ Aucun véhicule disponible</span>
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </c:forEach>
        
        <c:if test="${empty resultats}">
            <div style="text-align: center; padding: 40px; background: #f8f9fa; border-radius: 8px;">
                <h3 style="color: #6c757d;">Aucune réservation trouvée pour cette date</h3>
                <p style="color: #6c757d;">Veuillez sélectionner une autre date ou ajouter des réservations.</p>
            </div>
        </c:if>
    </div>
</body>
</html>
