DROP SCHEMA IF EXISTS normalizacion_ventas CASCADE;

CREATE SCHEMA normalizacion_ventas;

SET search_path TO normalizacion_ventas;

CREATE TABLE categoria(
    categoria_id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE producto(
    producto_codigo VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    categoria_id INT NOT NULL,
    CONSTRAINT fk_producto_categoria
        FOREIGN KEY (categoria_id)
        REFERENCES categoria(categoria_id)
);

CREATE TABLE cliente(
    cliente_doc VARCHAR(20) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    telefono VARCHAR(30) NOT NULL,
    direccion VARCHAR(150) NOT NULL,
    ciudad VARCHAR(80) NOT NULL
);

CREATE TABLE vendedor(
    vendedor_id VARCHAR(10) PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    zona VARCHAR(80) NOT NULL
);

CREATE TABLE venta(
    venta_id VARCHAR(10) PRIMARY KEY,
    fecha_venta DATE NOT NULL,
    cliente_doc VARCHAR(20) NOT NULL,
    vendedor_id VARCHAR(10) NOT NULL,
    metodo_pago VARCHAR(80) NOT NULL,
    entidad_pago VARCHAR(80) NOT NULL,

    CONSTRAINT fk_venta_cliente
        FOREIGN KEY (cliente_doc)
        REFERENCES cliente(cliente_doc),

    CONSTRAINT fk_venta_vendedor
        FOREIGN KEY (vendedor_id)
        REFERENCES vendedor(vendedor_id)
);

CREATE TABLE detalle_venta(
    venta_id VARCHAR(10) NOT NULL,
    producto_codigo VARCHAR(10) NOT NULL,

    cantidad NUMERIC(10,2)
        NOT NULL
        CHECK (cantidad > 0),

    precio_unitario NUMERIC(12,2)
        NOT NULL
        CHECK (precio_unitario >= 0),

    descuento NUMERIC(12,2)
        NOT NULL
        DEFAULT 0
        CHECK (descuento >= 0),

    PRIMARY KEY (venta_id, producto_codigo),

    CONSTRAINT fk_detalle_venta
        FOREIGN KEY (venta_id)
        REFERENCES venta(venta_id),

    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (producto_codigo)
        REFERENCES producto(producto_codigo)
);