#En este archivo se hara la insercion de datos

-- LOCALES
INSERT INTO locales (nombre, direccion, telefono, activo) VALUES
('Kiosco Centro', 'Av. Siempre Viva 123', '111111111', true),
('Almacen Norte', 'Calle Falsa 456', '222222222', true),
('Supermercado Sur', 'Av. Libertad 789', '333333333', true),
('MiniMarket Este', 'Calle Real 101', '444444444', true),
('Almacen Oeste', 'Av. Central 202', '555555555', true),
('Tienda Norte', 'Calle Luna 303', '666666666', true),
('Kiosco Sur', 'Av. Sol 404', '777777777', true),
('Almacen Centro', 'Calle Estrella 505', '888888888', true),
('MiniMarket Norte', 'Av. Mar 606', '999999999', true),
('Supermercado Este', 'Calle Rio 707', '101010101', true);

-- PRODUCTOS
INSERT INTO productos (nombre, categoria, precio, stock) VALUES
('Arroz', 'Alimentos', 1200, 50),
('Fideos', 'Alimentos', 900, 40),
('Aceite', 'Alimentos', 2500, 30),
('Azucar', 'Alimentos', 800, 20),
('Harina', 'Alimentos', 1000, 25),
('Leche', 'Lacteos', 1500, 60),
('Queso', 'Lacteos', 3000, 15),
('Manteca', 'Lacteos', 2000, 10),
('Galletas', 'Snacks', 700, 50),
('Jugo', 'Bebidas', 1200, 35);

-- CHOFERES
INSERT INTO choferes (nombre, documento, telefono, activo) VALUES
('Juan Perez', '12345678', '111111111', true),
('Carlos Lopez', '87654321', '222222222', true),
('Ana Gomez', '11223344', '333333333', true),
('Lucia Diaz', '55667788', '444444444', true),
('Mario Torres', '99887766', '555555555', true),
('Laura Sanchez', '44332211', '666666666', true),
('Pablo Ruiz', '66778899', '777777777', true),
('Sofia Flores', '33445566', '888888888', true),
('Diego Ramos', '77889900', '999999999', true),
('Clara Medina', '11002233', '101010101', true);

-- CAMIONETAS
INSERT INTO camionetas (patente, marca, capacidad_kg, disponibilidad) VALUES
('ABC123', 'Ford', 1000, true),
('XYZ789', 'Toyota', 1200, true),
('DEF456', 'Chevrolet', 900, true),
('GHI101', 'Renault', 800, true),
('JKL202', 'Fiat', 700, true),
('MNO303', 'Peugeot', 1100, true),
('PQR404', 'Volkswagen', 950, true),
('STU505', 'Hyundai', 1000, true),
('VWX606', 'Kia', 1050, true),
('YZA707', 'Nissan', 1200, true);

-- PEDIDOS
INSERT INTO pedidos (fecha, id_local, id_chofer, id_camioneta) VALUES
('2026-03-15', 1, 1, 1),
('2026-03-16', 2, 2, 2),
('2026-03-17', 3, 3, 3),
('2026-03-18', 4, 4, 4),
('2026-03-19', 5, 5, 5),
('2026-03-20', 6, 6, 6),
('2026-03-21', 7, 7, 7),
('2026-03-22', 8, 8, 8),
('2026-03-23', 9, 9, 9),
('2026-03-24', 10, 10, 10);

-- DETALLE PEDIDO
INSERT INTO detalle_pedido (id_detalle, id_pedido, id_producto, cantidad) VALUES
(1, 1, 1, 5),
(2, 1, 2, 3),
(3, 2, 3, 2),
(4, 2, 4, 4),
(5, 3, 5, 6),
(6, 3, 6, 3),
(7, 4, 7, 2),
(8, 4, 8, 1),
(9, 5, 9, 10),
(10, 5, 10, 5);

SELECT * FROM camionetas;
SELECT * FROM choferes;
SELECT * FROM detalle_pedido;
SELECT * FROM locales;
SELECT * FROM pedidos;
SELECT * FROM productos;

