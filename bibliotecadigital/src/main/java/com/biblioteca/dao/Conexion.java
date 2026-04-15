package com.biblioteca.dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class Conexion {

    private static Connection connection;

    public static Connection getConnection() {
    try {
        if (connection == null || connection.isClosed()) {
            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/biblioteca",
                    "root",
                    "celina0203ivaisa"
            );
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return connection;
}
}