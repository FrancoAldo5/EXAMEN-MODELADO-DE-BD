CREATE DATABASE techstore_sales;
USE techstore_sales;

CREATE TABLE clientes (
  id_cliente SERIAL PRIMARY KEY,
  nombre VARCHAR(100),
  email VARCHAR(100),
  ciudad VARCHAR(50)
);

CREATE TABLE sucursales (
  id_sucursal SERIAL PRIMARY KEY,
  nombre_sucursal VARCHAR(100),
  ciudad VARCHAR(50)
);

CREATE TABLE ventas (
  id_venta SERIAL PRIMARY KEY,
  id_cliente INT REFERENCES clientes(id_cliente),
  id_sucursal INT REFERENCES sucursales(id_sucursal),
  fecha_venta DATE
);

CREATE TABLE detalle_ventas (
  id_detalle SERIAL PRIMARY KEY,
  id_venta INT REFERENCES ventas(id_venta),
  sku_producto VARCHAR(20),  
  cantidad INT,
  precio_venta_momento DECIMAL(10,2)
);
