#Creacion de base de datos

CREATE DATABASE IF NOT EXISTS distribuidora_alimentos;

#Se pone en uso la base de datos

USE distribuidora_alimentos;

#Creacion de tablas

CREATE TABLE IF NOT EXISTS locales (
	id_local INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    activo BOOLEAN
);

#Insercion de data
/*
INSERT INTO locales VALUES (nombre, direccion, telefono, activo) VALUES ...

*/

CREATE TABLE IF NOT EXISTS productos (
	id_producto INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    categoria VARCHAR(50),
    precio DECIMAL,
    stock INT
);

#Insercion de data
/*
INSERT INTO productos (nombre, categoria, precio, stock) VALUES (...)

*/

CREATE TABLE IF NOT EXISTS choferes (
	id_chofer INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    documento VARCHAR(20),
    telefono VARCHAR(20),
    activo BOOLEAN
);

#Insercion de data
/*
INSERT INTO choferes (nombre, documento, telefono, activo) VALUES (...)

*/
    
CREATE TABLE IF NOT EXISTS camionetas (
	id_camioneta INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    patente VARCHAR(10),
    marca VARCHAR(50),
    capacidad_kg INT,
    disponibilidad BOOLEAN
);

#Insercion de data
/*
INSERT INTO camionetas (patente, marca, capacidad_kg, disponibilidad) VALUES (...)

*/    

CREATE TABLE IF NOT EXISTS pedidos (
	id_pedido INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    fecha DATE,
    id_local INT,
    id_chofer INT,
    id_camioneta INT,
    FOREIGN KEY (id_local) REFERENCES locales(id_local),
	FOREIGN KEY (id_chofer) REFERENCES choferes(id_chofer),
    FOREIGN KEY (id_camioneta) REFERENCES camionetas(id_camioneta)
);

#Insercion de data
/*
INSERT INTO pedidos (fecha) VALUES (...)

*/

CREATE TABLE IF NOT EXISTS detalle_pedido (
	id_detalle INT PRIMARY KEY,
    id_pedido INT,
    id_producto INT,
    cantidad INT,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

#############################################################################
#Creacion de Vistas
CREATE VIEW vista_pedidos_completos AS
SELECT 
	p.id_pedido,
    p.fecha,
    l.nombre AS local,
    c.nombre AS chofer,
    ca.patente
FROM pedidos p
JOIN locales l ON p.id_local = l.id_local
JOIN choferes c ON p.id_chofer = c.id_chofer
JOIN camionetas ca ON p.id_camioneta = ca.id_camioneta;

CREATE VIEW vista_detalle_pedidos AS
SELECT 
    dp.id_detalle,
    p.id_pedido,
    pr.nombre AS producto,
    dp.cantidad,
    pr.precio,
    (dp.cantidad * pr.precio) AS subtotal
FROM detalle_pedido dp
JOIN productos pr ON dp.id_producto = pr.id_producto
JOIN pedidos p ON dp.id_pedido = p.id_pedido;

CREATE VIEW vista_stock_productos AS
SELECT 
    id_producto,
    nombre,
    categoria,
    stock
FROM productos;

#############################################################################

#Creacion de funciones
DELIMITER $$

CREATE FUNCTION calcular_total_pedido(p_id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE total DECIMAL(10,2);

    SELECT SUM(dp.cantidad * pr.precio)
    INTO total
    FROM detalle_pedido dp
    JOIN productos pr ON dp.id_producto = pr.id_producto
    WHERE dp.id_pedido = p_id;

    RETURN total;
END$$

DELIMITER ;

#############################################################################

#Creacion de Stored Procedured
DELIMITER $$

CREATE PROCEDURE crear_pedido(
    IN p_fecha DATE,
    IN p_local INT,
    IN p_chofer INT,
    IN p_camioneta INT
)
BEGIN
    INSERT INTO pedidos (fecha, id_local, id_chofer, id_camioneta)
    VALUES (p_fecha, p_local, p_chofer, p_camioneta);
END$$

DELIMITER ;

DELIMITER $$

CREATE PROCEDURE agregar_producto_a_pedido(
    IN p_id_pedido INT,
    IN p_id_producto INT,
    IN p_cantidad INT
)
BEGIN
    INSERT INTO detalle_pedido (id_detalle, id_pedido, id_producto, cantidad)
    VALUES (NULL, p_id_pedido, p_id_producto, p_cantidad);
END$$

DELIMITER ;

#############################################################################

#Creacion de Trigger
DELIMITER $$

CREATE TRIGGER trigger_reducir_stock
AFTER INSERT ON detalle_pedido
FOR EACH ROW
BEGIN
    UPDATE productos
    SET stock = stock - NEW.cantidad
    WHERE id_producto = NEW.id_producto;
END$$

DELIMITER ;