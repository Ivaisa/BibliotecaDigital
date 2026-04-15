<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="es">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Gestión de Préstamos - Biblioteca Digital</title>

            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
        </head>

        <body>

            <div class="container wide-container">
                <h2><i class="fas fa-exchange-alt"></i> Gestión de <span>Préstamos</span></h2>

                <div
                    style="background: #f8fbff; padding: 20px; border-radius: 12px; border: 1px dashed var(--border-color); margin-bottom: 2rem;">
                    <form action="${pageContext.request.contextPath}/prestamos" method="post"
                        style="display: flex; gap: 10px; align-items: center;">
                        <select name="libroId" required
                            style="flex: 2; padding: 0.8rem; border-radius: 0.75rem; border: 2px solid var(--border-color); background: #f8fbff;">
                            <option value="" disabled selected>Selecciona un libro por título...</option>
                            <c:forEach var="l" items="${listaLibros}">
                                <option value="${l.id}">[ID: ${l.id}] - ${l.titulo}</option>
                            </c:forEach>
                        </select>

                        <button type="submit" class="btn" style="flex: 1;">
                            <i class="fas fa-plus"></i> Prestar
                        </button>
                    </form>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th><i class="fas fa-user"></i> Usuario</th>
                            <th><i class="fas fa-book"></i> Libro</th>
                            <th style="text-align: center;">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="p" items="${lista}">
                            <tr>
                                <td><strong>#${p[0]}</strong></td>
                                <td>${p[1]}</td>
                                <td>${p[2]}</td>
                                <td style="text-align: center;">
                                    <a href="${pageContext.request.contextPath}/prestamos?action=delete&id=${p[0]}"
                                        class="btn btn-danger"
                                        style="padding: 5px 12px; font-size: 0.8rem; width: auto;"
                                        onclick="return confirm('¿Estás seguro de eliminar este préstamo?')">
                                        <i class="fas fa-trash"></i> Eliminar
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>

                        <c:if test="${empty lista}">
                            <tr>
                                <td colspan="4" style="text-align: center; color: var(--text-light); padding: 2rem;">
                                    No hay préstamos registrados actualmente.
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>

                <div
                    style="display: flex; justify-content: space-between; margin-top: 2rem; border-top: 1px solid var(--border-color); padding-top: 1.5rem;">
                    <button onclick="history.back()" class="btn btn-secondary" style="width: auto;">
                        <i class="fas fa-arrow-left"></i> Volver Atrás
                    </button>
                    <a href="${pageContext.request.contextPath}/dashboard.jsp" class="btn btn-secondary"
                        style="width: auto;">
                        <i class="fas fa-home"></i> Menú Principal
                    </a>
                </div>
            </div>

        </body>

        </html>