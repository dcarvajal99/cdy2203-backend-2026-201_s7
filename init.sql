-- Inicializacion de la base de datos para la veterinaria
USE mydatabase;

-- Tabla de usuarios para autenticacion JWT (minimo 3 usuarios)
CREATE TABLE IF NOT EXISTS user (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255),
    password VARCHAR(255) NOT NULL
);

INSERT INTO user (username, email, password) VALUES
('prueba', 'prueba@veterinaria.cl', '123456'),
('admin', 'admin@veterinaria.cl', 'admin'),
('veterinario', 'vet@veterinaria.cl', 'vet123');

-- Tabla de pacientes (mascotas)
CREATE TABLE IF NOT EXISTS patient (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255),
    species VARCHAR(255),
    breed VARCHAR(255),
    age INT,
    owner VARCHAR(255)
);

INSERT INTO patient (name, species, breed, age, owner) VALUES
('Firulais', 'Perro', 'Labrador', 5, 'Juan Perez'),
('Michi', 'Gato', 'Siames', 3, 'Maria Lopez'),
('Rocky', 'Perro', 'Pastor Aleman', 7, 'Carlos Diaz');
