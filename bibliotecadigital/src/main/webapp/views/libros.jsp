<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
        <!DOCTYPE html>
        <html lang="es">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Gestión de Libros - Biblioteca Digital</title>

            <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">
            <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/styles.css">
        </head>

        <body>

            <div class="container wide-container">
                <h2><i class="fas fa-book"></i> Gestión de <span>Libros</span></h2>

                <div
                    style="background: #f8fbff; padding: 25px; border-radius: 12px; border: 1px solid var(--border-color); margin-bottom: 2rem; text-align: left;">
                    <h3 style="margin-top: 0; color: var(--text-main); font-size: 1rem;">
                        <i class="fas fa-edit"></i> ${not empty libro.id ? 'Editar Libro' : 'Registrar Nuevo Libro'}
                    </h3>

                    <form action="${pageContext.request.contextPath}/libros" method="post"
                        style="display: grid; grid-template-columns: 1fr 1fr auto; gap: 15px; align-items: end;">
                        <input type="hidden" name="id" value="${libro.id}">

                        <div style="text-align: left;">
                            <label style="font-size: 0.8rem; font-weight: 600; color: var(--text-light);">Título</label>
                            <input type="text" name="titulo" placeholder="Ej: Don Quijote" value="${libro.titulo}"
                                required style="margin-bottom: 0;">
                        </div>

                        <div style="text-align: left;">
                            <label style="font-size: 0.8rem; font-weight: 600; color: var(--text-light);">Autor</label>
                            <input type="text" name="autor" placeholder="Ej: Cervantes" value="${libro.autor}" required
                                style="margin-bottom: 0;">
                        </div>

                        <button type="submit" class="btn" style="height: 46px;">
                            <i class="fas fa-save"></i> Guardar
                        </button>
                    </form>
                </div>

                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th><i class="fas fa-heading"></i> Título</th>
                            <th><i class="fas fa-user-pen"></i> Autor</th>
                            <th style="text-align: center;">Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="l" items="${lista}">
                            <tr>
                                <td><strong>#${l.id}</strong></td>
                                <td>${l.titulo}</td>
                                <td>${l.autor}</td>
                                <td style="text-align: center; display: flex; gap: 8px; justify-content: center;">
                                    <a href="${pageContext.request.contextPath}/libros?action=edit&id=${l.id}"
                                        class="btn btn-secondary"
                                        style="padding: 6px 12px; font-size: 0.8rem; width: auto;">
                                        <i class="fas fa-pencil-alt"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/libros?action=delete&id=${l.id}"
                                        class="btn btn-danger"
                                        style="padding: 6px 12px; font-size: 0.8rem; width: auto;"
                                        onclick="return confirm('¿Eliminar este libro?')">
                                        <i class="fas fa-trash"></i>
                                    </a>
                                </td>
                            </tr>
                        </c:forEach>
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