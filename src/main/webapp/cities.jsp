<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Villes de ${country.country} - Sakila</title>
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
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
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
            font-size: 2.5em;
            margin-bottom: 10px;
        }
        
        .content {
            padding: 30px;
        }
        
        .breadcrumb {
            margin-bottom: 20px;
            font-size: 14px;
        }
        
        .breadcrumb a {
            color: #667eea;
            text-decoration: none;
        }
        
        .breadcrumb a:hover {
            text-decoration: underline;
        }
        
        .actions {
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            text-decoration: none;
            display: inline-block;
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
        
        .btn-edit {
            background: #4CAF50;
            color: white;
            padding: 8px 15px;
            font-size: 14px;
            margin-right: 5px;
        }
        
        .btn-delete {
            background: #f44336;
            color: white;
            padding: 8px 15px;
            font-size: 14px;
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            border-radius: 10px;
            overflow: hidden;
        }
        
        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        th, td {
            padding: 15px;
            text-align: left;
        }
        
        th {
            font-weight: 600;
            text-transform: uppercase;
            font-size: 14px;
            letter-spacing: 1px;
        }
        
        tbody tr {
            border-bottom: 1px solid #f0f0f0;
            transition: background 0.3s ease;
        }
        
        tbody tr:hover {
            background: #f8f9ff;
        }
        
        .country-info {
            background: linear-gradient(135deg, #f8f9ff 0%, #e8ecff 100%);
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            border-left: 5px solid #667eea;
        }
        
        .country-info h3 {
            color: #667eea;
            margin-bottom: 10px;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 18px;
        }
        
        .message {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏙️ Villes de ${country.country}</h1>
            <p>Base de données Sakila</p>
        </div>
        
        <div class="content">
            <div class="breadcrumb">
                <a href="${pageContext.request.contextPath}/countries?action=list">← Retour à la liste des pays</a>
            </div>
            
            <c:if test="${not empty message}">
                <div class="message">${message}</div>
            </c:if>
            
            <div class="country-info">
                <h3>Informations sur le pays</h3>
                <p><strong>ID:</strong> ${country.country_id}</p>
                <p><strong>Pays:</strong> ${country.country}</p>
                <p><strong>Nombre de villes:</strong> ${country.cities.size()}</p>
                <p><strong>Dernière mise à jour:</strong> ${country.lastUpdate}</p>
            </div>
            
            <div class="actions">
                <h2>Liste des Villes</h2>
                <a href="${pageContext.request.contextPath}/cities?action=add&countryId=${country.country_id}" 
                   class="btn btn-primary">
                    ➕ Ajouter une ville
                </a>
            </div>
            
            <c:choose>
                <c:when test="${not empty country.cities}">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Ville</th>
                                <th>Dernière mise à jour</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${country.cities}" var="city">
                                <tr>
                                    <td>${city.city_id}</td>
                                    <td>${city.city}</td>
                                    <td>${city.lastUpdate}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/cities?action=edit&id=${city.city_id}" 
                                           class="btn btn-edit">✏️ Modifier</a>
                                        <a href="${pageContext.request.contextPath}/cities?action=delete&id=${city.city_id}&countryId=${country.country_id}" 
                                           class="btn btn-delete"
                                           onclick="return confirm('Êtes-vous sûr de vouloir supprimer cette ville ?')">
                                           🗑️ Supprimer
                                        </a>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="no-data">
                        Aucune ville trouvée pour ce pays.
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>