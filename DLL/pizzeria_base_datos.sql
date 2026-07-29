CREATE DATABASE campus_pizza
USE campus_pizza



CREATE TABLE productos(
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL UNIQUE,
    ingredientes VARCHAR(200) NOT NULL,
    cantidad_vendido INT NOT NULL
);

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente VARCHAR(100) NOT NULL UNIQUE,
    tipo_pedido VARCHAR(20) NOT NULL
        CHECK (estado IN ('PARA RECOGER', 'CONSUMIR EN PIZZERIA')),
    adiciones VARCHAR (150) NOT NULL
);

CREATE TABLE combos(
    id INT AUTO_INCREMENT PRIMARY KEY,
    combo VARCHAR (89) NOT NULL UNIQUE 
);