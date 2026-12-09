CREATE DATABASE tiendalatam;

SELECT current_database();

CREATE TABLE categorias (
	categoria_id				INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nombre_categoria			TEXT NOT NULL UNIQUE,
	descripcion					TEXT
);

CREATE TABLE paises (
	pais_id						INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	codigo_pais					VARCHAR(2) NOT NULL UNIQUE,
	nombre_pais					TEXT NOT NULL UNIQUE,
	continente					TEXT NOT NULL
);

CREATE TABLE tipos_cliente (
	tipo_cliente_id				INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nombre_tipo					TEXT NOT NULL UNIQUE,
	descripcion					TEXT
);

DROP TABLE ciudades;

CREATE TABLE sucursales (
	sucursal_id					INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nombre_sucursal				TEXT NOT NULL,
	ciudad						TEXT NOT NULL,
	pais_id						INTEGER NOT NULL REFERENCES paises(pais_id),
	direccion_completa			TEXT NOT NULL,
	activo						BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE empleados (
	empleado_id					INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nombre						TEXT NOT NULL,
	apellido					TEXT NOT NULL,
	email						TEXT,
	sucursal_id					INTEGER NOT NULL REFERENCES sucursales(sucursal_id),
	fecha_ingreso				DATE NOT NULL,
	cargo						TEXT NOT NULL,
	activo						BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE clientes (
	cliente_id					INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	nombre						TEXT NOT NULL,
	apellido					TEXT NOT NULL,
	email						TEXT,
	telefono					VARCHAR(20),
	pais_id						INTEGER NOT NULL REFERENCES paises(pais_id),
	ciudad						TEXT NOT NULL,
	tipo_cliente_id				INTEGER NOT NULL REFERENCES tipos_cliente(tipo_cliente_id),
	fecha_registro				DATE NOT NULL,
	activo						BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE productos (
	producto_id					INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	codigo_producto				VARCHAR(10) NOT NULL,
	nombre_producto				TEXT NOT NULL UNIQUE,
	categoria_id				INTEGER NOT NULL REFERENCES categorias(categoria_id),
	precio						NUMERIC(10,2) NOT NULL DEFAULT 0,
	stock						INTEGER NOT NULL DEFAULT 0,
	descripcion					TEXT,
	activo						BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE pedidos (
	pedido_id					INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	cliente_id					INTEGER NOT NULL REFERENCES clientes(cliente_id),
	sucursal_id					INTEGER NOT NULL REFERENCES sucursales(sucursal_id),
	empleado_id					INTEGER NOT NULL REFERENCES empleados(empleado_id),
	fecha_pedido				DATE NOT NULL,
	estado						TEXT NOT NULL,
	total						NUMERIC(10,2) NOT NULL,
	notas						TEXT
);

CREATE TABLE detalle_pedidos (
	detalle_id					INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	pedido_id					INTEGER NOT NULL REFERENCES pedidos(pedido_id),
	producto_id					INTEGER NOT NULL REFERENCES productos(producto_id),
	cantidad					INTEGER NOT NULL,
	precio_unitario				NUMERIC(10,2) NOT NULL	
);

-- comando con pqsl para importar csv a las tablas
-- \copy [nombre tabla] FROM '[path csv]' WITH (FORMAT csv, HEADER [si tiene encabezados TRUE, de lo contrario FALSE], DELIMITER '[el caracter separador]');
