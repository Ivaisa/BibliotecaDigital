package com.biblioteca.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

import com.biblioteca.dao.PrestamoDAO;
import com.biblioteca.dao.LibroDAO;
import com.biblioteca.model.Libro;
import com.biblioteca.model.Prestamo;
import com.biblioteca.model.Usuario;

public class PrestamoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        PrestamoDAO prestamoDao = new PrestamoDAO();
        LibroDAO libroDao = new LibroDAO();

        try {
            if (action == null) {
                // Cargamos datos para el selector y la tabla
                List<Libro> listaLibros = libroDao.listar();
                req.setAttribute("listaLibros", listaLibros);
                req.setAttribute("lista", prestamoDao.listarDetalle());

                // IMPORTANTE: Ruta a la carpeta views
                req.getRequestDispatcher("views/prestamos.jsp").forward(req, resp);

            } else if ("delete".equals(action)) {
                String idParam = req.getParameter("id");
                if (idParam != null) {
                    int id = Integer.parseInt(idParam);
                    prestamoDao.eliminar(id);
                }
                // Redirección limpia al mismo servlet
                resp.sendRedirect(req.getContextPath() + "/prestamos");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error al procesar préstamos");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String libroIdStr = req.getParameter("libroId");
        HttpSession session = req.getSession();
        Usuario usuarioActual = (Usuario) session.getAttribute("usuario");

        if (usuarioActual != null && libroIdStr != null) {
            try {
                Prestamo p = new Prestamo();
                p.setUsuarioId(usuarioActual.getId());
                p.setLibroId(Integer.parseInt(libroIdStr));

                PrestamoDAO dao = new PrestamoDAO();
                dao.insertar(p);

                // Éxito: Redirigir al listado (doGet)
                resp.sendRedirect(req.getContextPath() + "/prestamos");
            } catch (Exception e) {
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath() + "/prestamos?error=insert");
            }
        } else {
            // No hay sesión: Al login en la raíz
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
        }
        
    }
}