-- Crear tabla personas
CREATE TABLE IF NOT EXISTS personas (
    id       BIGINT AUTO_INCREMENT PRIMARY KEY,
    nombre   VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    email    VARCHAR(80) NOT NULL
);
-- Insertar registros de ejemplo
INSERT INTO personas (nombre, apellido, email) VALUES('Jhon',  'Silva',  'jhon.silva.laura@vallegrande.edu.pe');
INSERT INTO personas (nombre, apellido, email) VALUES('Juan',   'Perez',     'juan.perez@example.com');