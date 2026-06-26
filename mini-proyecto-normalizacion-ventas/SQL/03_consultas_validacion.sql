SELECT
    v.venta_id,
    SUM((d.cantidad * d.precio_unitario) - d.descuento) AS total_calculado
FROM venta v
JOIN detalle_venta d
ON v.venta_id = d.venta_id
GROUP BY v.venta_id
ORDER BY v.venta_id;


SELECT
    p.producto_codigo,
    p.nombre AS producto_nombre,
    SUM(d.cantidad) AS unidades_vendidas
FROM producto p
JOIN detalle_venta d
ON p.producto_codigo = d.producto_codigo
GROUP BY p.producto_codigo, p.nombre
ORDER BY unidades_vendidas DESC;


SELECT
    ve.vendedor_id,
    ve.nombre AS vendedor_nombre,
    COUNT(DISTINCT v.venta_id) AS cantidad_ventas,
    SUM((d.cantidad * d.precio_unitario) - d.descuento) AS valor_total
FROM vendedor ve
JOIN venta v
ON ve.vendedor_id = v.vendedor_id
JOIN detalle_venta d
ON v.venta_id = d.venta_id
GROUP BY ve.vendedor_id, ve.nombre
ORDER BY valor_total DESC;


SELECT
    c.cliente_doc,
    c.nombre AS cliente_nombre,
    v.venta_id,
    v.fecha_venta,
    p.nombre AS producto,
    d.cantidad
FROM cliente c
JOIN venta v
ON c.cliente_doc = v.cliente_doc
JOIN detalle_venta d
ON v.venta_id = d.venta_id
JOIN producto p
ON d.producto_codigo = p.producto_codigo
ORDER BY c.nombre, v.fecha_venta;


SELECT
    d.venta_id,
    d.producto_codigo
FROM detalle_venta d
LEFT JOIN venta v
ON d.venta_id = v.venta_id
LEFT JOIN producto p
ON d.producto_codigo = p.producto_codigo
WHERE v.venta_id IS NULL
   OR p.producto_codigo IS NULL;