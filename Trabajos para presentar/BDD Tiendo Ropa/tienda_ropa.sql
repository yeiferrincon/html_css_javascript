-- Database: tienda_ropa

-- DROP DATABASE IF EXISTS tienda_ropa;

CREATE DATABASE tienda_ropa
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'Spanish_Colombia.1252'
    LC_CTYPE = 'Spanish_Colombia.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;


--empleados

CREATE TABLE empleados(
    id_empleado SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    cargo VARCHAR(100) NOT NULL,
    salario NUMERIC(10,2) NOT NULL,
    telefono VARCHAR(20)
);


--clientes

CREATE TABLE clientes(
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    cedula VARCHAR(20),
    telefono VARCHAR(20),
    correo VARCHAR(50),
    direccion TEXT
);


--categorias

CREATE TABLE categorias(
    id_categoria SERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL
);


--productos

CREATE TABLE productos(
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    precio NUMERIC(10,2) NOT NULL,
    stock INT NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);



-- ventas

CREATE TABLE ventas(
    id_venta SERIAL PRIMARY KEY,
    fecha DATE NOT NULL,
    id_cliente INT,
    id_empleado INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado)
);


--detalle_venta

CREATE TABLE detalle_venta(
    id_detalle SERIAL PRIMARY KEY,
    id_venta INT,
    id_producto INT,
    cantidad INT,
    precio_unitario NUMERIC(10,2) NOT NULL,
    FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);




---Insert empleados

INSERT INTO empleados (nombre,cargo,salario,telefono)
VALUES
('Maritza Hernandez','Administradora',3000000,'3158309567'),
('ALIX PIZAMOS','Vendedora',1800000,'3114136005'),
('INGRID PIZAMOS','Vendedora',1800000,'3502830561');
('Juan Camilo Rojas','Vendedor',1600000,'300100001'),
('María Fernanda Gómez','Cajera',1500000,'300100002'),
('Andrés Felipe Martínez','Supervisor',2500000,'300100003'),
('Luisa Fernanda Torres','Vendedora',1700000,'300100004'),
('Carlos Andrés Ramírez','Cajero',1550000,'300100005'),
('Natalia Andrea López','Supervisora',2600000,'300100006'),
('Jhon Alexander Pérez','Vendedor',1800000,'300100007'),
('Diana Carolina Castro','Cajera',1500000,'300100008'),
('Luis Eduardo Herrera','Supervisor',2700000,'300100009'),
('Paula Andrea Vargas','Vendedora',1750000,'300100010');

--insert clientes

INSERT INTO clientes (nombre,cedula,telefono,correo,direccion)
VALUES
(1,'DIANA ROJAS FERNANDEZ','12345678','3001234567','carlos@gmail.com','Calle 10 #20-30'),
(2,'YEIFER RINCON Hernandez','87654321','3007654321','laura@gmail.com','Carrera 15 #30-45'),
(3,'SEBASTIAN RINCON ROJAS','45678912','3009876543','pedro@gmail.com','Calle 8 #12-50');
(4,'Carlos Alberto Gomez','1012345678','3002000001','carlos@gmail.com','Cali'),
(5,'Maria Rodriguez','1023456789','3002000002','maria@gmail.com','Palmira'),
(6,'Luis Perez','1034567890','3002000003','luis@gmail.com','Jamundi'),
(7,'Diana Lopez','1045678901','3002000004','diana@gmail.com','Yumbo'),
(8,'Jorge Castro','1056789012','3002000005','jorge@gmail.com','Cali'),
(9,'Paula Vargas','1067890123','3002000006','paula@gmail.com','Palmira'),
(10,'Andres Rios','1078901234','3002000007','andres@gmail.com','Jamundi'),
(11,'Valentina Herrera','1089012345','3002000008','valentina@gmail.com','Cali'),
(12,'Miguel Torres','1090123456','3002000009','miguel@gmail.com','Yumbo'),
(13,'Laura Martinez','1101234567','3002000010','laura@gmail.com','Cali'),
(14,'Camilo Ramirez','1112345678','3002000011','camilo@gmail.com','Palmira'),
(15,'Natalia Gomez','1123456789','3002000012','natalia@gmail.com','Jamundi');


-- insert categorias
INSERT INTO categorias(nombre)
VALUES
('DAMA'),
('HOMBRE'),
('NIÑA'),
('NIÑO');

--Insert productos


INSERT INTO productos(nombre,precio,stock,id_categoria)
VALUES
('Blusa manga larga',87000,15,1),
('Blusa manga corta',52000,20,1),
('Vestido casual',120000,10,1),

('Pantalon jean hombre',99000,18,2),
('Camiseta algodon hombre',73000,25,2),
('Chaqueta jean hombre',105000,8,2),

('Conjunto niña',85000,12,3),
('Falda niña',65000,10,3),

('Short niño',70000,14,4),
('Camiseta niño',52000,20,4);



--insert ventas

INSERT INTO ventas (id_venta,fecha,id_cliente,id_empleado) VALUES
(1,'2026-02-15',1,2),
(2,'2026-02-28',2,1),
(3,'2026-03-10',3,2),
(4,'2026-03-12',1,3),
(5,'2026-03-13',2,2),
(6,'2026-03-14',3,1),
(7,'2026-03-15',4,2),
(8,'2026-03-16',5,3),
(9,'2026-03-17',6,1),
(10,'2026-03-18',7,2),
(11,'2026-03-19',8,1),
(12,'2026-03-20',9,2),
(13,'2026-03-21',10,3),
(14,'2026-03-22',11,1),
(15,'2026-03-23',12,2),
(16,'2026-03-24',13,3),
(17,'2026-03-25',14,1),
(18,'2026-03-26',15,2),
(19,'2026-03-27',4,3),
(20,'2026-03-28',5,1),
(21,'2026-03-29',6,2),
(22,'2026-03-30',7,3),
(23,'2026-03-31',8,1),
(24,'2026-04-01',9,2),
(25,'2026-04-02',10,3);


-- insert ventas
INSERT INTO detalle_venta (id_detalle,id_venta,id_producto,cantidad,precio_unitario) VALUES
(1,1,1,2,87000),
(2,1,4,1,99000),
(3,2,3,1,120000),
(4,3,7,2,85000),
(5,4,2,1,52000),
(6,4,5,1,73000),
(7,5,6,1,105000),
(8,6,8,1,65000),
(9,7,9,2,70000),
(10,8,10,1,52000),
(11,9,1,1,87000),
(12,9,3,1,120000),
(13,10,4,1,99000),
(14,11,5,1,73000),
(15,12,6,1,105000),
(16,13,7,1,85000),
(17,14,8,2,65000),
(18,15,9,1,70000),
(19,16,10,2,52000),
(20,17,1,1,87000),
(21,18,2,2,52000),
(22,19,3,1,120000),
(23,20,4,1,99000),
(24,21,5,1,73000),
(25,22,6,1,105000),
(26,23,7,2,85000),
(27,24,8,1,65000),
(28,25,9,1,70000);

---select empleados

SELECT * FROM empleados;

--select clientes

SELECT * FROM clientes;

--select productos

SELECT * FROM productos;


---Cantidad vendida por producto
SELECT 
    p.id_producto,
    p.nombre,
    p.stock AS stock_actual,
    COALESCE(SUM(d.cantidad),0) AS total_vendido,
    (p.stock + COALESCE(SUM(d.cantidad),0)) AS stock_inicial
FROM productos p
LEFT JOIN detalle_venta d 
    ON p.id_producto = d.id_producto
GROUP BY p.id_producto, p.nombre, p.stock
ORDER BY p.id_producto;


-- venta mensual por empleados
SELECT 
    e.nombre AS empleado,
    TO_CHAR(v.fecha, 'YYYY-MM') AS mes,
    SUM(d.cantidad * d.precio_unitario) AS total_vendido,
    SUM(d.cantidad) AS total_unidades_vendidas,
    COUNT(DISTINCT d.id_producto) AS productos_diferentes,
    STRING_AGG(DISTINCT p.nombre, ', ') AS productos
FROM ventas v
INNER JOIN empleados e ON v.id_empleado = e.id_empleado
INNER JOIN detalle_venta d ON v.id_venta = d.id_venta
INNER JOIN productos p ON p.id_producto = d.id_producto 
GROUP BY e.nombre, TO_CHAR(v.fecha, 'YYYY-MM')
ORDER BY e.nombre, mes;



--GLOSARIO

COALESCE NOS PERMITE CAMBIAR EL RESULTADO SI ES NULL POR UN VALOR DETERMINADO EN ESTE CASO 0
TO_CHAR  PERMITE CONVERTIR UN VALOR A TEXTO, Y EN ESTE CASO NOS AYUDA AGRUPAR POR MES ES DECIR 2026-02-15 2026-02-05 ENTONCES QUEDA EN 2026-02
COUNT(DISTINCT PERMITE CONTAR LOS VALORES QUE SE ENCUENTRA DIFERENTES. EN ESTE CASO VALIDA SI LOS ID ES DIFERENTE Y LOS CUENTA PARA SABER SI VENDIO UN MISMO PRODUCTO O VENDIO 3 PRODUCTOS DIFERENTES
STRING_AGG(DISTINCT PERMITE UNIR VALORES EN UNA CAMPO SEPARADO POR UN VALOR O CARACTER QUE SE DEFINA EN ESTE CASO LA , CON ESPACIO.



--Actividad de consultas
--1.	 Listar ventas del día con datos de cliente y vendedor

SELECT 
    v.id_venta,
    v.fecha,
    c.nombre AS cliente,
    e.nombre AS empleado,
    e.cargo
FROM ventas v
LEFT JOIN clientes c ON v.id_cliente = c.id_cliente
LEFT JOIN empleados e ON v.id_empleado = e.id_empleado
WHERE v.fecha = CURRENT_DATE;


--2.	Top 5 productos más vendidos por cantidad

SELECT 
    p.nombre,
    SUM(dv.cantidad) AS total_vendido
FROM detalle_venta dv
JOIN productos p ON dv.id_producto = p.id_producto
GROUP BY p.nombre
ORDER BY total_vendido DESC
LIMIT 5;


--3.	Monto total vendido por categoría de producto
SELECT 
    c.nombre AS categoria,
    SUM(dv.cantidad * dv.precio_unitario) AS total_vendido
FROM detalle_venta dv
JOIN productos p ON dv.id_producto = p.id_producto
JOIN categorias c ON p.id_categoria = c.id_categoria
GROUP BY c.nombre
ORDER BY total_vendido DESC;


--4.	Ventas por vendedor (empleado) con rol
SELECT 
    e.nombre,
    e.cargo,
    COUNT(v.id_venta) AS total_ventas
FROM ventas v
JOIN empleados e ON v.id_empleado = e.id_empleado
GROUP BY e.nombre, e.cargo
ORDER BY total_ventas DESC;



--5.	Mostrar productos con precio mayor a 50
SELECT 
    nombre,
    precio,
    stock
FROM productos
WHERE precio > 70000;


--6.	Mostrar empleados y su rol
SELECT 
    nombre,
    cargo
FROM empleados;


--7.	Mostrar ventas con nombre del cliente

SELECT 
    nombre,
    cargo
FROM empleados;


--8.	Mostrar productos vendidos (detalle de venta)

SELECT 
    dv.id_detalle,
    v.id_venta,
    p.nombre AS producto,
    dv.cantidad,
    dv.precio_unitario
FROM detalle_venta dv
JOIN ventas v ON dv.id_venta = v.id_venta
JOIN productos p ON dv.id_producto = p.id_producto;


