<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <c:choose>
            <c:when test="${mode == 'add' && type == 'country'}">Ajouter un pays</c:when>
            <c:when test="${mode == 'edit' && type == 'country'}">Modifier un pays</c:when>
            <c:when test="${mode == 'add' && type == 'city'}">Ajouter une ville</c:when>
            <c:otherwise>Formulaire</c:otherwise>
        </c:choose>
    </title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .container {
            max-width: 600px;
            width: 100%;
            background: white;
            border-radius: 15px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .header h1 {
            font-size: 2em;
            margin-bottom: 10px;
        }
        
        .content {
            padding: 40px;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        
        input[type="text"],
        input[type="hidden"] {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
        }
        
        input[type="text"]:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn {
            flex: 1;
            padding: 14px 25px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s ease;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .btn-secondary {
            background: #6c757d;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #5a6268;
        }
        
        .info-box {
            background: #f8f9ff;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #667eea;
        }
        
        .info-box p {
            margin: 5px 0;
            color: #555;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>
                <c:choose>
                    <c:when test="${mode == 'add' && type == 'country'}">➕ Ajouter un pays</c:when>
                    <c:when test="${mode == 'edit' && type == 'country'}">✏️ Modifier un pays</c:when>
                    <c:when test="${mode == 'add' && type == 'city'}">➕ Ajouter une ville</c:when>
                    <c:otherwise>Formulaire</c:otherwise>
                </c:choose>
            </h1>
        </div>
        
        <div class="content">
            <c:choose>
                <c:when test="${type == 'country'}">
                    <!-- Formulaire pour les pays -->
                    <form action="${pageContext.request.contextPath}/countries" method="post">
                        <input type="hidden" name="action" value="save">
                        
                        <c:if test="${mode == 'edit'}">
                            <input type="hidden" name="id" value="${country.country_id}">
                            <div class="info-box">
                                <p><strong>ID:</strong> ${country.country_id}</p>
                                <p><strong>Dernière mise à jour:</strong> ${country.lastUpdate}</p>
                            </div>
                        </c:if>
                        
                        <div class="form-group">
                            <label for="country">Nom du pays *</label>
                            <input type="text" 
                                   id="country" 
                                   name="country" 
                                   value="${country.country}" 
                                   required 
                                   maxlength="50"
                                   placeholder="Entrez le nom du pays">
                        </div>
                        
                        <div class="button-group">
                            <button type="submit" class="btn btn-primary">
                                <c:choose>
                                    <c:when test="${mode == 'add'}">💾 Ajouter</c:when>
                                    <c:otherwise>💾 Enregistrer</c:otherwise>
                                </c:choose>
                            </button>
                            <a href="${pageContext.request.contextPath}/countries?action=list" 
                               class="btn btn-secondary">
                                ❌ Annuler
                            </a>
                        </div>
                    </form>
                </c:when>
                
                <c:when test="${type == 'city'}">
                    <!-- Formulaire pour les villes -->
                    <form action="${pageContext.request.contextPath}/cities" method="post">
                        <input type="hidden" name="action" value="save">
                        
                        <c:if test="${mode == 'edit'}">
                            <input type="hidden" name="id" value="${city.city_id}">
                            <div class="info-box">
                                <p><strong>ID:</strong> ${city.city_id}</p>
                                <p><strong>Dernière mise à jour:</strong> ${city.lastUpdate}</p>
                            </div>
                        </c:if>
                        
                        <c:choose>
                            <c:when test="${mode == 'edit'}">
                                <!-- Mode édition: sélecteur de pays -->
                                <div class="form-group">
                                    <label for="countryId">Pays *</label>
                                    <select id="countryId" 
                                            name="countryId" 
                                            required
                                            style="width: 100%; padding: 12px 15px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 16px;">
                                        <c:forEach items="${countries}" var="c">
                                            <option value="${c.country_id}" 
                                                    <c:if test="${c.country_id == city.country.country_id}">selected</c:if>>
                                                ${c.country}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <!-- Mode ajout: pays fixe -->
                                <input type="hidden" name="countryId" value="${country.country_id}">
                                <div class="info-box">
                                    <p><strong>Pays:</strong> ${country.country}</p>
                                    <p><strong>ID du pays:</strong> ${country.country_id}</p>
                                </div>
                            </c:otherwise>
                        </c:choose>
                        
                        <div class="form-group">
                            <label for="city">Nom de la ville *</label>
                            <input type="text" 
                                   id="city" 
                                   name="city" 
                                   value="${city.city}"
                                   required 
                                   maxlength="50"
                                   placeholder="Entrez le nom de la ville">
                        </div>
                        
                        <div class="button-group">
                            <button type="submit" class="btn btn-primary">
                                <c:choose>
                                    <c:when test="${mode == 'add'}">💾 Ajouter</c:when>
                                    <c:otherwise>💾 Enregistrer</c:otherwise>
                                </c:choose>
                            </button>
                            <a href="${pageContext.request.contextPath}/countries?action=view&id=${mode == 'edit' ? city.country.country_id : country.country_id}" 
                               class="btn btn-secondary">
                                ❌ Annuler
                            </a>
                        </div>
                    </form>
                </c:when>
            </c:choose>
        </div>
    </div>
</body>
</html>