package com.biblioteca.dao;

import java.sql.*;
import java.util.*;
import com.biblioteca.model.Prestamo;

public class PrestamoDAO {

    public void insertar(Prestamo p) {
        String sql = "INSERT INTO prestamo (usuario_id, libro_id) VALUES (?, ?)";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, p.getUsuarioId());
            ps.setInt(2, p.getLibroId());
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public List<String[]> listarDetalle() {
        List<String[]> lista = new ArrayList<>();
        // JOIN para obtener nombres en lugar de IDs
        String sql = "SELECT p.id, u.username, l.titulo FROM prestamo p " +
                     "JOIN usuario u ON p.usuario_id=u.id " +
                     "JOIN libro l ON p.libro_id=l.id " +
                     "ORDER BY p.id DESC"; // Los más nuevos primero
        
        try (Connection con = Conexion.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            
            while (rs.next()) {
                lista.add(new String[]{
                    String.valueOf(rs.getInt("id")), // ID del préstamo
                    rs.getString("username"),        // Nombre del usuario
                    rs.getString("titulo")           // Título del libro
                });
            }
        } catch (Exception e) { 
            e.printStackTrace(); 
        }
        return lista;
    }

    public void eliminar(int id) {
        String sql = "DELETE FROM prestamo WHERE id = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}