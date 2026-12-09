CREATE TABLE IF NOT EXISTS productos (
    producto_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nombre         VARCHAR(150) NOT NULL,
    categoria_id   INTEGER NOT NULL,
    precio         NUMERIC(10,2) NOT NULL,
    stock          INTEGER NOT NULL DEFAULT 0,
    fecha_creacion TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================================
-- TABLA: pedidos
-- ==========================================================

CREATE TABLE IF NOT EXISTS pedidos (
    pedido_id  INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id INTEGER NOT NULL,
    fecha      TIMESTAMP NOT NULL,
    total      NUMERIC(12,2) NOT NULL DEFAULT 0
);

-- ==========================================================
-- INSERTS: productos
-- ==========================================================

INSERT INTO productos (nombre, categoria_id, precio, stock) VALUES
('Aceite de Oliva Extra Virgen 500ml', 1, 8.90, 40),
('Arroz Grano Largo 1kg', 1, 2.40, 120),
('Azucar Rubia 1kg', 1, 1.95, 90),
('Café Molido Premium 250g', 1, 6.80, 55),
('Fideos Spaghetti 500g', 1, 1.50, 150),
('Harina Integral 1kg', 1, 2.10, 80),
('Leche Entera 1L', 1, 1.25, 200),
('Sal Marina 500g', 1, 0.95, 140),
('Audifonos Bluetooth', 2, 29.99, 35),
('Cargador USB-C 25W', 2, 14.50, 70),
('Mouse Inalambrico', 2, 18.90, 60),
('Monitor 24 Pulgadas', 2, 159.99, 15),
('Notebook 14 Pulgadas', 2, 649.00, 10),
('Teclado Mecanico', 2, 54.75, 25),
('Webcam Full HD', 2, 39.90, 28),
('Disco SSD 1TB', 2, 89.99, 20),
('Camisa Blanca Hombre', 3, 24.90, 50),
('Chaqueta Denim Mujer', 3, 49.90, 18),
('Jeans Slim Fit', 3, 34.50, 45),
('Polera Basica Negra', 3, 12.99, 100),
('Zapatillas Urbanas', 3, 59.90, 30),
('Calcetines Pack x3', 3, 7.25, 110),
('Bufanda Lana', 3, 15.40, 22),
('Gorra Deportiva', 3, 13.60, 40),
('Silla de Oficina', 4, 129.90, 12),
('Escritorio Melamina', 4, 199.00, 8),
('Lampara de Escritorio', 4, 22.80, 33),
('Organizador de Cajones', 4, 11.50, 65),
('Estante Modular', 4, 89.40, 14),
('Cojin Decorativo', 4, 9.90, 75),
('Mesa Lateral', 4, 45.00, 16),
('Alfombra Pequeña', 4, 27.30, 21),
('Balon de Futbol', 5, 19.90, 26),
('Bicicleta Urbana', 5, 320.00, 6),
('Mancuernas 10kg', 5, 42.50, 19),
('Mat de Yoga', 5, 17.80, 31),
('Botella Deportiva 1L', 5, 8.40, 85),
('Casco de Ciclismo', 5, 36.70, 17),
('Guantes de Entrenamiento', 5, 16.20, 29),
('Cuerda para Saltar', 5, 6.95, 54);

-- ==========================================================
-- INSERTS: pedidos
-- ==========================================================

INSERT INTO pedidos (cliente_id, fecha, total) VALUES
(101, '2026-02-10 09:15:00', 125.90),
(102, '2026-02-11 11:40:00', 89.50),
(103, '2026-02-12 16:05:00', 240.00),
(104, '2026-02-13 13:20:00', 58.75),
(105, '2026-02-14 18:45:00', 315.30),
(106, '2026-02-15 10:10:00', 44.90),
(107, '2026-02-16 17:35:00', 199.99);

-- ORDER BY básico: ascendente (por defecto)
SELECT nombre, precio
FROM productos
ORDER BY precio ASC;

-- ORDER BY descendente
SELECT nombre, precio
FROM productos
ORDER BY precio DESC;

-- ORDER BY múltiples columnas
SELECT nombre, categoria_id, precio
FROM productos
ORDER BY categoria_id ASC, precio DESC;

-- TOP 10 de productos por precio
SELECT producto_id, nombre, precio
FROM productos
ORDER BY precio DESC
LIMIT 10;

-- Los 3 pedidos más recientes
SELECT pedido_id, cliente_id, fecha
FROM pedidos
ORDER BY fecha DESC
LIMIT 3;

-- LIMIT + OFFSET: paginación
-- Página 1: filas 1 a 10
SELECT nombre, precio
FROM productos
ORDER BY nombre
LIMIT 10 OFFSET 0;

-- Página 2: filas 11 a 20
SELECT nombre, precio
FROM productos
ORDER BY nombre
LIMIT 10 OFFSET 10;

-- Página 3: filas 21 a 30
SELECT nombre, precio
FROM productos
ORDER BY nombre
LIMIT 10 OFFSET 20;

-- ORDER BY con NULLs
-- En ASC, por defecto los NULL quedan al final
SELECT nombre, precio
FROM productos
ORDER BY precio ASC;

-- En DESC, por defecto los NULL quedan al inicio
SELECT nombre, precio
FROM productos
ORDER BY precio DESC;


-- Tarea
-- Los 5 productos más caros
SELECT producto_id, nombre, precio
FROM productos
ORDER BY precio DESC
LIMIT 5;

-- Los 10 clientes registrados más recientemente
-- SELECT cliente_id, nombre, fecha_creacion
-- FROM clientes
-- ORDER BY fecha_creacion DESC
-- LIMIT 10;

-- Los últimos 3 pedidos ordenados de forma descendente
SELECT pedido_id, cliente_id, fecha, total
FROM pedidos
ORDER BY fecha DESC
LIMIT 3;

