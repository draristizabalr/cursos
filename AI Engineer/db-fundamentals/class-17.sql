-- ==== FUNCIONES DE TEXTO =====

-- UPPER / LOWER / TRIM
SELECT UPPER('hola mundo')          AS mayusculas;
SELECT LOWER('HOLA MUNDO')          AS minusculas;
SELECT TRIM(' espacios  ')          AS sin_espacios;
SELECT LTRIM('    izquierda')       AS sin_espacios_izquierda;
SELECT RTRIM('derecha   ')          AS sin_espacios_derecha;

-- LENGTH
SELECT LENGTH('nombre de mi clase') AS largo_nombre;

-- CONCAT y operador ||
SELECT 'Walter Calcagno' || ' - ' || 'walter@inegocios.cl' AS info_cliente;

-- Crear tabla
CREATE TABLE IF NOT EXISTS personas (
  nombre          VARCHAR(50),
  apellido        VARCHAR(50)
);

-- Insertar datos
INSERT INTO personas (nombre, apellido) VALUES 
  ('Walter', 'Calcagno'),
  ('María', 'Gonzáles'),
  ('Juan', 'Pérez');

-- Consulta donde usamos concat
SELECT nombre || ' ' || apellido as nombre_completo
FROM personas;

-- SUBSTRING
SELECT SUBSTRING('PostgreSQL' FROM 1 FOR 7) AS parte;
SELECT LEFT('PostgreSQL', 4);
SELECT RIGHT('PostgreSQL', 3);

-- REPLACE
SELECT REPLACE('walter@wedata.cl', '@', ' [dentro_de] ') AS email_seguro;


