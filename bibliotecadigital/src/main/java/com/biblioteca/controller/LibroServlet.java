package com.biblioteca.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import com.biblioteca.dao.LibroDAO;
import com.biblioteca.model.Libro;

public class LibroServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        LibroDAO dao = new LibroDAO();

        try {
            if (action == null) {
                // Listado normal
                req.setAttribute("lista", dao.listar());
                req.getRequestDispatcher("views/libros.jsp").forward(req, resp);

            } else if (action.equals("edit")) {
               
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("libro", dao.obtener(id));
                
                req.setAttribute("lista", dao.listar());
                req.getRequestDispatcher("views/libros.jsp").forward(req, resp);

            } else if (action.equals("delete")) {
                int id = Integer.parseInt(req.getParameter("id"));
                dao.eliminar(id);
               
                resp.sendRedirect(req.getContextPath() + "/libros");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        LibroDAO dao = new LibroDAO();

        String id = req.getParameter("id");
        String titulo = req.getParameter("titulo");
        String autor = req.getParameter("autor");

        Libro l = new Libro();
        l.setTitulo(titulo);
        l.setAutor(autor);

        try {
            if (id == null || id.isEmpty() || id.equals("null")) {
                dao.insertar(l);
            } else {
                l.setId(Integer.parseInt(id));
                dao.actualizar(l);
            }
            // Después de guardar, volvemos al listado
            resp.sendRedirect(req.getContextPath() + "/libros");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/libros?error=1");
        }
    }
}