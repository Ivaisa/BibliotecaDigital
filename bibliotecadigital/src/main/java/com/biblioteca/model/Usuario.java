package com.biblioteca.model;

public class Usuario {
    private int id;
    private String username;

    public void setId(int id) { this.id = id; }
    public void setUsername(String username) { this.username = username; }
    

    public int getId() { return id; }
    public String getUsername() { return username; }

    private String password;

    public void setPassword(String password) { this.password = password; }
    public String getPassword() { return password; }
}