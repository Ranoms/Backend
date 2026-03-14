<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Voitures Disponibles</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 50px; }
        .voiture-card { border: 1px solid #ddd; padding: 15px; margin: 10px 0; border-radius: 5px; background-color: #f9f9f9; }
        .voiture-card.disponible { border-left: 5px solid #28a745; }
        .voiture-card.indisponible { border-left: 5px solid #dc3545; background-color: #f8d7da; }
        h1 { color: #333; }
        h2 { color: #666; }
        ul { list-style-type: none; padding: 0; }
        li { margin: 5px 0; }
        .back-link { display: inline-block; padding: 10px 20px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; margin-bottom: 20px; }
        .reserve-btn { display: inline-block; padding: 8px 16px; background-color: #28a745; color: white; text-decoration: none; border-radius: 3px; font-size: 12px; }
        .reserve-btn:disabled { background-color: #6c757d; cursor: not-allowed; }
        .message { background-color: #d4edda; color: #155724; padding: 10px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #c3e6cb; }
        .error { background-color: #f8d7da; color: #721c24; padding: 10px; border-radius: 4px; margin-bottom: 20px; border: 1px solid #f5c6cb; }
        .search-form { background-color: #f8f9fa; padding: 20px; border-radius: 5px; margin-bottom: 20px; border: 1px solid #dee2e6; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input, .form-group select { padding: 8px; border: 1px solid #ddd; border-radius: 4px; width: 200px; }
        .form-group button { padding: 10px 20px; background-color: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; }
        .form-group button:hover { background-color: #0056b3; }
    </style>
</head>
<body>
    <h1>🚗 Voitures Disponibles</h1>
    
    <!-- Lien de retour -->
    <a href="/voiture" class="back-link">← Retour à la liste des voitures</a>
    
    <!-- Messages -->
    <c:if test="${not empty message}">
        <div class="message">
            <strong>${message}</strong>
        </div>
    </c:if>
    
    <c:if test="${not empty error}">
        <div class="error">
            <strong>${error}</strong>
        </div>
    </c:if>
    
    <!-- Formulaire de recherche -->
    <div class="search-form">
        <h3>🔍 Recherche de voitures</h3>
        <form action="/voiture/disponibles" method="get">
            <div class="form-group">
                <label for="type">Type de carburant:</label>
                <select name="type" id="type">
                    <option value="">Tous les types</option>
                    <option value="Gasoil">Gasoil</option>
                    <option value="Essence">Essence</option>
                    <option value="Hybride">Hybride</option>
                    <option value="Électrique">Électrique</option>
                </select>
            </div>
            <div class="form-group">
                <label for="nbPersonne">Nombre de personnes minimum:</label>
                <input type="number" name="nbPersonne" id="nbPersonne" min="1" max="10" placeholder="Ex: 4">
            </div>
            <div class="form-group">
                <button type="submit">Rechercher</button>
            </div>
        </form>
    </div>
    
    <!-- Liste des voitures -->
    <c:if test="${empty voitures or voitures.size() == 0}">
        <div class="error">
            <strong>❌ Aucune voiture disponible correspondant à vos critères !</strong>
        </div>
    </c:if>
    
    <c:forEach var="voiture" items="${voitures}" varStatus="iterStat">
        <div class="voiture-card ${voiture.disponible ? 'disponible' : 'indisponible'}">
            <h2>🚗 Voiture ${iterStat.count}: ${voiture.marque}</h2>
            <ul>
                <li><strong>ID:</strong> ${voiture.id}</li>
                <li><strong>Marque:</strong> ${voiture.marque}</li>
                <li><strong>Nombre de places:</strong> ${voiture.nbplaces}</li>
                <li><strong>Type:</strong> ${voiture.type}</li>
                <li><strong>Vitesse moyenne:</strong> ${voiture.vitessemoyenne} km/h</li>
                <li><strong>Statut:</strong> 
                    <c:choose>
                        <c:when test="${voiture.disponible}">
                            <span style="color: #28a745;">✅ Disponible</span>
                        </c:when>
                        <c:otherwise>
                            <span style="color: #dc3545;">❌ Indisponible</span>
                        </c:otherwise>
                    </c:choose>
                </li>
                <c:if test="${not voiture.disponible and voiture.nbrPersonne > 0}">
                    <li><strong>Personnes à bord:</strong> ${voiture.nbrPersonne}</li>
                </c:if>
                <c:if test="${voiture.trajetMinimum > 0}">
                    <li><strong>Trajet minimum:</strong> ${voiture.trajetMinimum} km</li>
                </c:if>
            </ul>
            
            <!-- Actions -->
            <div style="margin-top: 15px;">
                <c:if test="${voiture.disponible}">
                    <form action="/voiture/reserver" method="post" style="display: inline;">
                        <input type="hidden" name="voitureId" value="${voiture.id}">
                        <div style="display: inline-block; margin-right: 10px;">
                            <input type="number" name="nbrPersonne" min="1" max="${voiture.nbplaces}" placeholder="Nb personnes" required style="padding: 5px; width: 100px;">
                        </div>
                        <button type="submit" class="reserve-btn">🔒 Réserver</button>
                    </form>
                </c:if>
                
                <a href="/voiture/recherche?marque=${voiture.marque}" style="display: inline-block; padding: 8px 16px; background-color: #17a2b8; color: white; text-decoration: none; border-radius: 3px; font-size: 12px;">
                    🔍 Voir cette marque
                </a>
            </div>
        </div>
    </c:forEach>
    
    <br>
    <div style="text-align: center; color: #666; font-size: 14px;">
        <p>📊 Total: ${voitures.size()} voiture(s) trouvée(s)</p>
    </div>
</body>
</html>
