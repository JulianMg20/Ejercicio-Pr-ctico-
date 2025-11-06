CREATE DATABASE TiendaTech;
USE TiendaTech;


CREATE TABLE Productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre_producto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT 0,
    fecha_ingreso DATE
);


CREATE TABLE Clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre_cliente VARCHAR(100) NOT NULL,
    ciudad VARCHAR(50),
    correo VARCHAR(100),
    fecha_registro DATE
);


CREATE TABLE Ventas (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    id_producto INT NOT NULL,
    id_cliente INT NOT NULL,
    cantidad INT NOT NULL,
    valor_total DECIMAL(10,2),
    fecha_venta DATE,
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto),
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente)
);


INSERT INTO Productos (nombre_producto, categoria, precio, stock, fecha_ingreso) VALUES 
('Asus Vivo X1605', 'Computador', 2115954.00, 15, '2025-04-10'),
('Mando inalámbrico DualSense', 'Accesorios', 314347.00, 10, '2025-06-10'),
('Teclado Gamer Ornata V3', 'Accesorios', 249000.00, 25, '2025-04-21'),
('Infinix GT 30 Pro', 'Celular', 1629900.00, 15, '2025-08-21'),
('Belkin Cargador USB-C 20W', 'Accesorios', 59000.00, 35, '2025-09-20');


INSERT INTO Clientes (nombre_cliente, ciudad, correo, fecha_registro) VALUES 
('Andres Llinas', 'Bogota', 'andllinas@gmail.com', '2025-03-31'),
('Juan Moreno', 'Medellin', 'junitomoreno@gmail.com', '2025-10-31'),
('Leonardo Castro', 'Pereira', 'leocastro@gmail.com', '2025-03-03'),
('Jorge Arias', 'Barranquilla', 'djorgitoarias@gmail.com', '2025-11-03'),
('Alvaro Montero', 'Guajira', 'alvaritomon@gmail.com', '2025-03-25');

INSERT INTO Ventas (id_producto, id_cliente, cantidad, valor_total, fecha_venta) VALUES
(1, 1, 1, 2115954.00, '2025-04-30'),
(2, 2, 2, 628694.00, '2025-06-28'),
(3, 3, 1, 249000.00, '2025-04-25'),
(4, 4, 1, 1629900.00, '2025-04-10'),
(5, 5, 2, 118000.00, '2025-03-15');

#Listar todos los productos
SELECT * FROM Productos;

#Clientes registrados en marzo de 2025
SELECT * FROM Clientes
WHERE MONTH(fecha_registro) = 3 
  AND YEAR(fecha_registro) = 2025;
  
#Consultar ventas de abril 2025.
SELECT * FROM Ventas
WHERE MONTH(fecha_venta) = 4 
  AND YEAR(fecha_venta) = 2025;

#Total de productos en inventario
SELECT * FROM productos

#Retos Extra
#Consultas avanzadas
SELECT 
    c.nombre_cliente,
    p.nombre_producto,
    v.cantidad,
    v.valor_total,
    v.fecha_venta
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
JOIN Productos p ON v.id_producto = p.id_producto;

#Crear una vista que muestre el resumen de ventas.

CREATE VIEW Vista_Resumen_Ventas AS
SELECT 
    v.id_venta,
    c.nombre_cliente,
    p.nombre_producto,
    v.cantidad,
    v.valor_total,
    v.fecha_venta
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
JOIN Productos p ON v.id_producto = p.id_producto
WHERE v.fecha_venta = (
    SELECT MAX(v2.fecha_venta)
    FROM Ventas v2
    WHERE v2.id_producto = v.id_producto
);

SELECT * FROM Vista_Resumen_Ventas;

#Crear una consulta que calcule el ingreso total diario
SELECT 
    fecha_venta, 
    SUM(valor_total) AS ingreso_total
FROM Ventas
GROUP BY fecha_venta
ORDER BY fecha_venta;

#Crear un procedimiento almacenado para consultar ventas por cliente.
DELIMITER $$

CREATE PROCEDURE VentasPorCliente()
BEGIN
    SELECT 
        c.id_cliente, c.nombre_cliente, v.id_venta,v.fecha_venta, v.valor_total
    FROM Ventas v
    JOIN Clientes c ON v.id_cliente = c.id_cliente;
END$$

DELIMITER ;

CALL VentasPorCliente();
