# Mini Proyecto - Normalización de un Sistema de Ventas

## Descripción

Este proyecto tiene como objetivo aplicar el proceso de normalización de una base de datos de ventas utilizando hasta la 3FN, eliminando redundancias, dependencias parciales y dependencias transitivas para obtener un modelo de datos eficiente y con integridad referencial.


# Tecnologías utilizadas

* PostgreSQL 16
* pgAdmin 4
* Docker 
* SQL


# Estructura del proyecto

mini-proyecto-normalizacion-ventas/
│
├── README.md
├── informe_normalizacion.pdf
├── diagrama_er.png
└── sql/
    ├── 00_tabla_cruda.sql
    ├── 01_modelo_normalizado.sql
    ├── 02_datos_normalizados.sql
    └── 03_consultas_validacion.sql



# Descripción de los archivos

## 00_tabla_cruda.sql

Contiene la creación de la tabla original sin normalizar.

## 01_modelo_normalizado.sql

Crea el esquema **normalizacion_ventas** y todas las tablas del modelo normalizado, incluyendo:

* Categoría
* Producto
* Cliente
* Vendedor
* Venta
* Detalle de venta

implementando:

* PRIMARY KEY
* FOREIGN KEY
* NOT NULL
* UNIQUE
* CHECK

## 02_datos_normalizados.sql

Inserta los datos normalizados en las tablas creadas anteriormente, evitando datos que lleguen a estar duplicados de clientes, vendedores, categorías y productos.

## 03_consultas_validacion.sql

Contiene las consultas para validar el funcionamiento del modelo:

* Total calculado por venta.
* Productos más vendidos.
* Ventas por vendedor.
* Historial de compras por cliente.
* Verificación de registros huérfanos.


# Modelo de datos

El modelo final fue normalizado hasta la Tercera Forma Normal (3FN).

Las entidades principales son:

* Cliente
* Vendedor
* Categoría
* Producto
* Venta
* Detalle de venta

Las relaciones entre ellas se implementan mediante claves foráneas para garantizar la integridad referencial.

# Restricciones implementadas

El modelo utiliza las siguientes restricciones:

* PRIMARY KEY
* FOREIGN KEY
* NOT NULL
* UNIQUE
* CHECK

Además:

* No existen atributos multivaluados.
* No existen dependencias parciales.
* No existen dependencias transitivas.
* El total de cada venta se puede reconstruir a partir del detalle de la venta.

# Validación

El modelo permite responder a las siguientes consultas:

* Total calculado por cada venta.
* Productos más vendidos.
* Ventas realizadas por cada vendedor.
* Historial de compras de un cliente.
* Verificación de registros huérfanos.
