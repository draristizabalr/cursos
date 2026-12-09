-- C17 · UPDATE: modificar datos existentes
-- Curso: SQL con PostgreSQL — TiendaLatam
-- REGLA DE ORO: siempre usar WHERE en el UPDATE
-- ============================================================

-- Preparar datos de ejemplo
CREATE TABLE IF NOT EXISTS clientes (
    cliente_id INTEGER PRIMARY KEY,
    nombre     TEXT NOT NULL,
    email      VARCHAR(100),
    activo     BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS productos (
    producto_id INTEGER PRIMARY KEY,
    nombre      TEXT NOT NULL,
    precio      NUMERIC(12,2),
    stock       INTEGER,
    categoria_id INTEGER
);

INSERT INTO clientes (cliente_id, nombre, email, activo) VALUES
    (1, 'María González', 'maria@email.cl', TRUE),
    (2, 'Carlos Rodríguez', 'carlos@email.cl', TRUE),
    (3, 'Ana Martínez', 'ana@email.ar', TRUE);

INSERT INTO productos (producto_id, nombre, precio, stock, categoria_id) VALUES
    (1, 'Laptop', 899.99, 5, 1),
    (2, 'Mouse', 25.50, 150, 1),
    (3, 'Teclado', 125.00, 8, 1),
    (4, 'Monitor', 299.99, 3, 1);

-- Ver datos antes del UPDATE
SELECT cliente_id, nombre, email, activo
FROM clientes
WHERE cliente_id = 1;

-- UPDATE básico: modificar una columna
UPDATE clientes
SET activo = FALSE
WHERE cliente_id = 1;

-- Ver datos después del UPDATE
SELECT cliente_id, nombre, email, activo
FROM clientes
WHERE cliente_id = 1;

-- UPDATE con múltiples columnas
UPDATE clientes
SET nombre = 'María Gonzales Reyes',
    activo = TRUE
WHERE cliente_id = 1;

-- verificar
SELECT cliente_id, nombre, email, activo
FROM clientes
WHERE cliente_id = 1;

-- UPDATE con RETURNING - ver qué cambió
UPDATE productos
SET precio = precio * 1.10
WHERE categoria_id = 1
RETURNING producto_id, nombre, precio;


