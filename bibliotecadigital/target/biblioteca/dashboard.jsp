<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page session="true" %>
        <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
            <!DOCTYPE html>
            <html lang="es">

            <head>
                <meta charset="UTF-8">
                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                <title>Panel Principal - Biblioteca Digital</title>

                <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap"
                    rel="stylesheet">
                <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
            </head>

            <body>

                <div class="container wide-container">
                    <div style="margin-bottom: 2rem;">
                        <div style="color: var(--primary); font-size: 2.5rem; margin-bottom: 0.5rem;">
                            <i class="fas fa-chart-line"></i>
                        </div>
                        <h2>Bienvenido a UNTEC, <span>${usuario.username}</span></h2>
                        <p style="color: var(--text-light);">¿Qué deseas gestionar el día de hoy?</p>
                    </div>

                    <div class="menu-grid">
                        <a href="${pageContext.request.contextPath}/libros" class="btn">
                            <i class="fas fa-book"></i> Ver Inventario
                        </a>
                        <a href="${pageContext.request.contextPath}/prestamos" class="btn">
                            <i class="fas fa-exchange-alt"></i> Préstamos
                        </a>
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger"
                            style="grid-column: span 2;">
                            <i class="fas fa-sign-out-alt"></i> Cerrar Sesión
                        </a>
                    </div>

                    <div
                        style="margin-top: 2.5rem; padding-top: 1.5rem; border-top: 1px solid var(--border-color); font-size: 0.85rem; color: var(--text-light);">
                        <i class="fas fa-calendar-alt"></i> Sesión iniciada el: <%= new
                            java.text.SimpleDateFormat("dd/MM/yyyy HH:mm").format(new java.util.Date()) %>
                    </div>
                </div>

            </body>

            </html>