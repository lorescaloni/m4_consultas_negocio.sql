Consulta 1- RESUMEN EJECUTIVO MENSUAL 
SELECT 
MONTH(fecha_venta) AS mes,
SUM(cantidad*precio_unitario) AS total_facturado,
COUNT(id_venta) AS cantidad_pedidos,
AVG(cantidad*precio_unitario) AS promedio_ticket
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY MONTH(fecha_venta);

Consulta 2- RANKING DE PRODUCTOS
SELECT TOP 5
id_producto,
SUM(cantidad) AS unidades_vendidas,
SUM(cantidad*precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY SUM(cantidad*precio_unitario) DESC;

Consulta 3- CLIENTES RECURRENTES
SELECT
id_cliente,
COUNT(*) AS cantidad_pedidos,
SUM(cantidad*precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING count(*) > 1
ORDER BY cantidad_pedidos DESC;

Consulta 4- MESES POR ENCIMA/ POR DEBAJO DEL PROMEDIO
SELECT
mes, total_facturado,
case
when total_facturado> promedio_mensual
then 'por encima'
else 'por debajo'
end AS comparacion_promedio
FROM 
(
  SELECT 
        MONTH(fecha_venta) AS mes,
		SUM(cantidad*precio_unitario) AS total_facturado,
		AVG(SUM(cantidad*precio_unitario)) OVER () AS promedio_mensual
FROM ventas
GROUP BY MONTH(fecha_venta)
) AS resumen_mensual 
ORDER BY mes;

HALLAZGO
1- EL PRODUCTO 1 ES EL PRINCIPAL GENERADOR DE FACTURACION. 
2- LA FACTURACION TOTAL REGISTRADA EN LAS 10 VENTAS ES DE $6.444
3- LOS CLIENTES REGISTRADOS REALIZARON MAS DE 1 PEDIDO.
