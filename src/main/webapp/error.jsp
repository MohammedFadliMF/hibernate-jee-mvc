<%@ page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Erreur - Sakila</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); min-height: 100vh; padding: 20px; display: flex; align-items: center; justify-content: center; }
        .container { max-width: 700px; width: 100%; background: white; border-radius: 15px; box-shadow: 0 20px 60px rgba(0,0,0,0.3); overflow: hidden; }
        .header { background: linear-gradient(135deg, #f44336 0%, #e91e63 100%); color: white; padding: 40px; text-align: center; }
        .header h1 { font-size: 3em; margin-bottom: 10px; }
        .header p { font-size: 1.2em; opacity: 0.9; }
        .content { padding: 40px; }
        .error-box { background: #fff3cd; border-left: 5px solid #f44336; padding: 20px; border-radius: 8px; margin-bottom: 30px; }
        .error-box h3 { color: #721c24; margin-bottom: 10px; }
        .error-box p { color: #856404; line-height: 1.6; }
        .error-details { background: #f8f9fa; padding: 15px; border-radius: 8px; margin-top: 10px; font-family: 'Courier New', monospace; font-size: 14px; color: #495057; word-wrap: break-word; }
        .actions { display: flex; gap: 15px; justify-content: center; margin-top: 30px; }
        .btn { padding: 14px 30px; border: none; border-radius: 8px; cursor: pointer; font-size: 16px; font-weight: 600; text-decoration: none; display: inline-block; text-align: center; transition: all 0.3s ease; }
        .btn-primary { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .btn-primary:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4); }
        .btn-secondary { background: #6c757d; color: white; }
        .btn-secondary:hover { background: #5a6268; transform: translateY(-2px); }
        .icon { font-size: 4em; margin-bottom: 20px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="icon">⚠️</div>
            <h1>Oups !</h1>
            <p>Une erreur s'est produite</p>
        </div>
        
        <div class="content">
            <div class="error-box">
                <h3>Détails de l'erreur</h3>
                
                <c:choose>
                    <c:when test="${not empty error}">
                        <p>${error}</p>
                    </c:when>
                    <c:when test="${not empty pageContext.exception}">
                        <p><strong>Type:</strong> ${pageContext.exception}</p>
                        <p><strong>Message:</strong> ${pageContext.exception.message}</p>
                        
                        <div class="error-details">
                            <strong>Stack Trace:</strong><br>
                            <c:forEach var="trace" items="${pageContext.exception.stackTrace}">
                                ${trace}<br>
                            </c:forEach>
                        </div>
                    </c:when>
                    <c:when test="${not empty requestScope['javax.servlet.error.exception']}">
                        <p>${requestScope['javax.servlet.error.exception'].message}</p>
                    </c:when>
                    <c:otherwise>
                        <p>Une erreur inattendue s'est produite. Veuillez réessayer.</p>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <p style="text-align: center; color: #666; margin-bottom: 20px;">
                Si le problème persiste, veuillez contacter l'administrateur système.
            </p>
            
            <div class="actions">
                <a href="${pageContext.request.contextPath}/countries?action=list" class="btn btn-primary">
                    🏠 Retour à l'accueil
                </a>
                <a href="javascript:history.back()" class="btn btn-secondary">
                    ← Page précédente
                </a>
            </div>
        </div>
    </div>
</body>
</html>
