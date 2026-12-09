-- SELECT
-- Creamos las tablas para el ejemplo
CREATE TABLE IF NOT EXISTS paises (
  pais_id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL UNIQUE,
  codigo          VARCHAR(3)
);

CREATE TABLE IF NOT EXISTS clientes (
  cliente_id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL,
  email           TEXT NOT NULL,
  telefono        VARCHAR(10),
  activo          BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS categorias (
  categoria_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL UNIQUE,
  descripcion     TEXT
);

CREATE TABLE IF NOT EXISTS productos (
  producto_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL UNIQUE,
  precio          NUMERIC(10,2) NOT NULL DEFAULT 0,
  stock           INTEGER NOT NULL DEFAULT 0,
  descripcion     TEXT,
  categoria_id    INTEGER NOT NULL REFERENCES categorias(categoria_id)
);

-- Insertar datos de ejemplo
INSERT INTO paises (nombre, codigo) VALUES
  ('Chile', 'CHL'),
  ('Argentina', 'ARG'),
  ('Colombia', 'COL');

INSERT INTO clientes (nombre, email, activo, telefono) VALUES
  ('Maria Gonzales', 'maria@email.com', TRUE, '9123546780'),
  ('Carlos Rogríguez', 'carlos@email.com', TRUE, NULL),
  ('Ana Martínez', 'ana@email.com', FALSE, '1234567890'),
  ('Luiz Vargas', 'luis@email.com', TRUE, '0987654321');

INSERT INTO categorias (nombre) VALUES
  ('Electrónica'),
  ('Comida'),
  ('Aseo personal'),
  ('Aseo hogar');

INSERT INTO productos (nombre, precio, stock, categoria_id) VALUES
  ('Laptop Dell', 899.99, 5, 1),
  ('Mouse Logitech', 25.50, 150, 1),
  ('Teclado Mecánico', 125.50, 8, 1),
  ('Monitor Samsung', 299.99, 3, 1);

-- Seleccionar datos de las tablas anteriores

SELECT * FROM clientes LIMIT 10;

SELECT 
  nombre, email, activo
FROM clientes LIMIT 10;

SELECT
  nombre, email
FROM clientes
WHERE activo = TRUE;

SELECT
  nombre, precio
FROM productos
WHERE precio > 100;

SELECT 
  nombre, precio
FROM productos
WHERE precio BETWEEN 50 AND 200;

SELECT
  nombre, codigo
FROM paises
WHERE codigo IN ('CHL', 'ARG', 'COL');

SELECT
  nombre, email
FROM clientes
WHERE nombre LIKE 'Mar%';

SELECT
  nombre, precio, stock
FROM productos
WHERE nombre LIKE '%Logitech';

SELECT
  nombre, email, telefono
FROM clientes
WHERE telefono IS NULL;

SELECT
  nombre, email, telefono
FROM clientes
WHERE telefono IS NOT NULL;

SELECT
  nombre, precio, stock
FROM productos
WHERE precio > 50 AND stock > 0;

SELECT
  nombre, codigo
FROM paises
WHERE codigo = 'CHL' OR codigo = 'ARG';

SELECT
  nombre, activo
FROM clientes
WHERE NOT activo = TRUE;

SELECT
  nombre, precio
FROM productos
ORDER BY precio DESC
LIMIT 10;

SELECT
  nombre AS cliente,
  email AS correo_electronico,
  activo AS vigente
FROM clientes
LIMIT 5;
