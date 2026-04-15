package com.biblioteca.dao;

import java.sql.*;
import com.biblioteca.model.Usuario;

public class UsuarioDAO {
    public Usuario login(String user, String pass) {
        Usuario u = null;
        String sql = "SELECT * FROM usuario WHERE username = ? AND password = ?";
        
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, user);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                u = new Usuario();
                u.setId(rs.getInt("id"));
                u.setUsername(rs.getString("username"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return u;
    }
}