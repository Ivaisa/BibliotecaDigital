package com.biblioteca.controller;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import com.biblioteca.dao.UsuarioDAO;
import com.biblioteca.model.Usuario;

public class LoginServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String user = req.getParameter("username");
        String pass = req.getParameter("password");

        UsuarioDAO dao = new UsuarioDAO();
        Usuario u = dao.login(user, pass);

        if (u != null) {
            // Guardamos el usuario en la sesión para que la app "lo recuerde"
            HttpSession session = req.getSession();
            session.setAttribute("usuario", u);
            resp.sendRedirect(req.getContextPath() + "/dashboard.jsp");
        } else {
            
            resp.sendRedirect("index.jsp?error=1");
        }
    }
}