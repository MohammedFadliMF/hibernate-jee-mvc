<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Liste des Pays - Sakila</title>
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
            margin-right: 5px;
        }
        
        .btn-view {
            background: #2196F3;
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
        
        .message {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .error {
            padding: 15px;
            margin-bottom: 20px;
            border-radius: 8px;
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .no-data {
            text-align: center;
            padding: 40px;
            color: #999;
            font-size: 18px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🌍 Gestion des Pays</h1>
            <p>Base de données Sakila</p>
        </div>
        
        <div class="content">
            <c:if test="${not empty message}">
                <div class="message">${message}</div>
            </c:if>
            
            <c:if test="${not empty error}">
                <div class="error">${error}</div>
            </c:if>
            
            <div class="actions">
                <h2>Liste des Pays</h2>
                <a href="${pageContext.request.contextPath}/countries?action=add" class="btn btn-primary">
                    ➕ Ajouter un pays
                </a>
            </div>
            
            <c:choose>
                <c:when test="${not empty countries}">
                    <table>
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Pays</th>
                                <th>Dernière mise à jour</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${countries}" var="country">
                                <tr>
                                    <td>${country.country_id}</td>
                                    <td>${country.country}</td>
                                    <td>${country.lastUpdate}</td>
                                    <td>
                                        <a href="${pageContext.request.contextPath}/countries?action=view&id=${country.country_id}" class="btn btn-view">🏙️ Villes</a>
                                        <a href="${pageContext.request.contextPath}/countries?action=edit&id=${country.country_id}" 
                                           class="btn btn-edit">✏️ Modifier</a>
                                        <a href="${pageContext.request.contextPath}/countries?action=delete&id=${country.country_id}" 
                                           class="btn btn-delete"
                                           onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce pays ?')">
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
                        Aucun pays trouvé dans la base de données.
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>