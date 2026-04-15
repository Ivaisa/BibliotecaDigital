<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Biblioteca Digital UNTEC - Login</title>
    
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
</head>
<body>

    <div class="container">
        <div style="color: var(--primary); font-size: 3rem; margin-bottom: 1rem;">
            <i class="fas fa-book-reader"></i>
        </div>
        
        <h2>Biblioteca <span>Digital</span> UNTEC</h2>
        
        <form action="login" method="post">
            <div style="position: relative;">
                <input type="text" name="username" placeholder="Nombre de usuario" required>
            </div>
            
            <div style="position: relative;">
                <input type="password" name="password" placeholder="Contraseña" required>
            </div>
            
            <button type="submit" class="btn">
                <i class="fas fa-sign-in-alt"></i> Iniciar Sesión
            </button>
        </form>

        <%-- Mostrar error si las credenciales fallan --%>
        <c:if test="${not empty param.error}">
            <p style="color: var(--danger); margin-top: 15px; font-weight: 600; font-size: 0.9rem;">
                <i class="fas fa-exclamation-circle"></i>
            </p>
        </c:if>
    </div>

</body>
</html>