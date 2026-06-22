-- =====================================
-- REPORTE SQL - CHALLENGER SISTEMA VENTAS
-- =====================================

-- 1. Mostrar todos los clientes registrados
 select nombre from clientes;

-- 2. Mostrar todos los productos disponibles
select id_detalle,cantidad,nombre from detalle_venta,productos;


-- 3. Mostrar todas las ventas realizadas
select  productos.nombre, detalle_venta.id_venta, ventas.fecha from productos,detalle_venta,ventas;


-- 4. Mostrar solo nombre y email de clientes
select nombre, email from clientes;


-- 5. Mostrar solo nombre y precio de productos
select nombre, precio from productos;


-- 6. Productos con precio mayor a 50000
select nombre,precio from productos where precio > 50000;


-- 7. Ventas realizadas el 2026-04-02
select * from ventas where ventas.fecha = '2026-04-02';


-- 8. Productos ordenados de mayor a menor precio
select nombre,precio from productos order by productos.precio desc;


-- 9. Clientes ordenados por nombre
select nombre from clientes order by  nombre asc;


-- 10. Detalles de venta con cantidad >= 2
select * from detalle_venta where cantidad >=2;


-- 11. Total de clientes
select count(*) as total_clientes from clientes;


-- 12. Total de productos
select count(*) as total_productos from productos;

-- 13. Total de ventas
select count(*) as total_ventas from productos;

-- 14. Precio promedio de productos
select avg(precio) as precio_promedio from productos;

-- 15. Suma total de precios de productos
select sum(precio) as total_precio from productos;

-- 16. Mostrar venta + nombre del cliente + fecha
select
ventas.id_venta,
ventas.fecha,
clientes.nombre as cliente,
productos.nombre as producto,
dv.cantidad
from ventas v
join clientes c on v.id_cliente = c.id_cliente
join detalle_venta dv on v.id_venta = dv.id_venta
join productos p on dv.id_producto = p.id_producto;

-- 17. Mostrar detalle de ventas con id_venta + nombre producto + cantidad


-- 18. Mostrar nombre del cliente + id de venta + fecha


-- 19. Mostrar nombre del producto + cantidad vendida + id de venta


-- 20. Mostrar cuántas ventas ha realizado cada cliente


-- 21. Mostrar solo los clientes con más de una venta


-- 22. Mostrar cuántas veces aparece cada producto en detalle_venta


-- 23. Mostrar solo los productos que aparecen más de una vez


-- 24. Mostrar las ventas que tienen más de un producto asociado


-- 25. Mostrar clientes cuya suma total de unidades compradas sea mayor a 2


-- 26. Consulta trampa que no devuelva resultados
-- Explicar por qué el resultado vacío es correcto