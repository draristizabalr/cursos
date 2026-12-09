CREATE TABLE empleados_demo (
  empleado_id     INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  nombre          TEXT NOT NULL,
  cargo           TEXT
);

-- ADD COLUMN: agregar una columna nueva
ALTER TABLE empleados_demo
      ADD COLUMN email TEXT,
      ADD COLUMN fecha_ingreso DATE NOT NULL DEFAULT CURRENT_DATE,
      ADD COLUMN activo BOOLEAN NOT NULL DEFAULT TRUE;

ALTER TABLE empleados_demo
ALTER COLUMN email TYPE VARCHAR(100),
ALTER COLUMN email SET NOT NULL;

ALTER TABLE empleados_demo
RENAME COLUMN cargo TO puesto;

ALTER TABLE empleados_demo
ADD CONSTRAINT email_unico UNIQUE (email);

ALTER TABLE empleados_demo
DROP COLUMN activo;

ALTER TABLE empleados_demo
RENAME TO empleados;

ALTER TABLE empleados
ADD COLUMN fecha_nacimiento DATE NOT NULL;

SELECT column_name, data_type, column_default
FROM information_schema.columns
WHERE table_name = 'empleados'
ORDER BY ordinal_position;

ALTER TABLE empleados
RENAME COLUMN fecha_nacimiento TO nacimiento;

SELECT column_name, data_type, column_default
FROM information_schema.columns
WHERE table_name = 'empleados'
ORDER BY ordinal_position;

ALTER TABLE empleados
DROP COLUMN nacimiento;

SELECT column_name, data_type, column_default
FROM information_schema.columns
WHERE table_name = 'empleados'
ORDER BY ordinal_position;
