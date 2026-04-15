# 📚 Biblioteca Digital - Java EE MVC

Aplicación web dinámica desarrollada en Java EE utilizando JSP, Servlets, JDBC y patrón MVC. Permite gestionar libros, usuarios y préstamos en una biblioteca digital.

---

## 🚀 Tecnologías utilizadas

- Java 21
- Java EE (Servlets + JSP)
- JSTL
- JDBC
- MySQL
- Apache Tomcat 10
- Maven 3.9
- HTML5 + CSS3

---

## 🧱 Arquitectura

El proyecto sigue el patrón **MVC**:

- **Model** → Clases: Usuario, Libro, Prestamo
- **DAO** → Acceso a datos con JDBC
- **Controller** → Servlets
- **View** → JSP + JSTL

---

## 🔐 Funcionalidades

### 👤 Usuarios
- Login de usuario
- Manejo de sesión con HttpSession

### 📚 Libros (CRUD completo)
- Crear libro
- Listar libros
- Editar libro
- Eliminar libro

### 📋 Préstamos
- Registrar préstamo
- Listar préstamos (con JOIN)
- Eliminar préstamo

---

## 🗄️ Base de datos

### Crear base de datos:

Ejecutar en MySQL:

```sql
CREATE DATABASE biblioteca;
USE biblioteca;

CREATE TABLE usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL
);

CREATE TABLE libro (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    autor VARCHAR(100) NOT NULL
);

CREATE TABLE prestamo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    libro_id INT NOT NULL,
    fecha_prestamo TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuario FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE,
    CONSTRAINT fk_libro FOREIGN KEY (libro_id) REFERENCES libro(id) ON DELETE CASCADE
);

USE biblioteca;

INSERT INTO usuario (username, password)
VALUES ('admin', '1234');

SELECT * FROM usuario;