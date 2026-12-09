-- INSERT
-- Crear tablas para los ejemplos
CREATE TABLE paises (
  pais_id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL UNIQUE,
  codigo          VARCHAR(3) NOT NULL UNIQUE
);

CREATE TABLE categorias (
  categoria_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL UNIQUE,
  descripcion     TEXT
);

CREATE TABLE tipos_cliente (
  tipo_cliente_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL UNIQUE,
  descripcion     TEXT
);

CREATE TABLE clientes (
  cliente_id      INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL,
  edad            INTEGER NOT NULL DEFAULT 1,
  tipo_documento  VARCHAR(30) NOT NULL,
  numero_documento INTEGER NOT NULL UNIQUE,
  email           TEXT NOT NULL UNIQUE,
  telefono        VARCHAR(10),
  tipo_cliente_id INTEGER NOT NULL REFERENCES tipos_cliente(tipo_cliente_id),
  activo          BOOLEAN NOT NULL DEFAULT TRUE
);

-- INSERT básico - siempre especificar columnas
INSERT INTO paises (nombre, codigo) VALUES ('Chile', 'CHL');
INSERT INTO paises (nombre, codigo) VALUES ('Colombia', 'COP');
INSERT INTO paises (nombre, codigo) VALUES ('Argentina', 'ARG');

-- Verificar INSERTs
SELECT * FROM paises;

-- INSERT multiple - varias filas en una sola sentencia
INSERT INTO paises (nombre, codigo) VALUES
  ('México', 'MEX'),
  ('Perú', 'PER'),
  ('Brasil', 'BRA');
  
-- Verificar INSERTs
SELECT * FROM paises;

-- INSERT con RETURNING - retorna el id generado
INSERT INTO categorias (nombre)
VALUES ('Electrónica')
RETURNING categoria_id, nombre;

-- RETURNING cualquier columna
INSERT INTO tipos_cliente (nombre)
VALUES ('Premium')
RETURNING *;

INSERT INTO tipos_cliente (nombre) VALUES
  ('Estandar'),
  ('Corporativo'),
  ('Mayorista')
RETURNING tipo_cliente_id, nombre;

-- INSERT con FK - el tipo_cliente_id debe existir
INSERT INTO clientes (nombre, tipo_documento, numero_documento, email, tipo_cliente_id)
VALUES ('Maria Gonzales', 'Cédula de ciudadanía', '1234567890', 'maria@email.cl', 1)
RETURNING cliente_id, nombre, email, edad;

-- INSERT multiple de clientes
INSERT INTO clientes (nombre, edad, tipo_documento, numero_documento, email, activo, tipo_cliente_id) VALUES
  ('David Ricardo Aristizábal', 34, 'Cédula de ciudadanía', '1053819554', 'david@email.com', TRUE, 1),
  ('Luisa Fernanda Trujillo Álvarez', 30, 'Cédula de ciudadanía', '1053845760', 'fernanda@email.com', TRUE, 2),
  ('Noah Aristizábal Trujillo', 3, 'Registro civil de nacimiento', '1247869629', 'noah@email.com', FALSE, 2)
RETURNING cliente_id, nombre, edad, email, tipo_cliente_id;

-- Tarea
CREATE TABLE productos (
  producto_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL UNIQUE,
  precio          NUMERIC(10,2) NOT NULL DEFAULT 0,
  categoria_id    INTEGER NOT NULL REFERENCES categorias(categoria_id)
);

INSERT INTO paises(nombre, codigo) VALUES
  ('Panamá', 'PAN'),
  ('Colombia', 'COL'),
  ('Venezuela', 'VEN'),
  ('Ecuador', 'ECU'),
  ('Perú', 'PER'),
  ('Brasil', 'BRA'),
  ('Argentina', 'ARG'),
  ('Bolivia', 'BOL'),
  ('Uruguay', 'URU'),
  ('Paraguay', 'PAR'),
  ('Chile', 'CHI')
RETURNING pais_id, nombre, codigo;

INSERT INTO categorias(nombre) VALUES
  ('Alimentos'),
  ('Aseo personal'),
  ('Aseo hogar'),
  ('Electrónica')
RETURNING categoria_id, nombre;

INSERT INTO productos(nombre, precio, categoria_id) VALUES
  ('Papa', 4000, 1),
  ('Papel higienico', 12000, 2),
  ('Trapeador', 11000, 3)
RETURNING producto_id, nombre, precio, categoria_id;
