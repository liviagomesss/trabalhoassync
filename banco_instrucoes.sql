CREATE DATABASE IF NOT EXISTS projeto_node_sequelize;
USE projeto_node_sequelize;

CREATE TABLE IF NOT EXISTS Usuarios (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  createdAt DATETIME,
  updatedAt DATETIME
);

CREATE TABLE IF NOT EXISTS Enderecos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  rua VARCHAR(255),
  cidade VARCHAR(255),
  estado VARCHAR(255),
  cep VARCHAR(20),
  usuarioId INT,
  createdAt DATETIME,
  updatedAt DATETIME,
  FOREIGN KEY (usuarioId) REFERENCES Usuarios(id) ON DELETE CASCADE
);
