-- *** BBDD 08_jardineria ***

-- 1 Devuelve el nombre de los clientes que no hayan hecho pagos y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.

SELECT id_cliente, nombre_cliente, id_empleado, nombre, apellido1, id_oficina, oficina
FROM clientes
LEFT JOIN empleados on fk_empleado_rep_ventas = id_empleado
JOIN oficinas ON fk_oficina = id_oficina
WHERE NOT EXISTS (select * from pagos where fk_cliente = id_cliente);



-- 2 Devuelve un listado que muestre los clientes que no han realizado ningún pago y los que no han realizado ningún pedido.

select distinct id_cliente, nombre_cliente
from clientes
left join pagos p on p.fk_cliente = id_cliente
left join pedidos ped on ped.fk_cliente = id_cliente
where p.id_transaccion is null or ped.id_pedido is null;


-- 3 Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.

SELECT c.nombre_cliente
FROM clientes c
INNER JOIN pagos p on c.id_cliente = p.fk_cliente;


-- 4 Calcula el número de clientes que tiene la empresa.

SELECT COUNT(id_cliente) Numero_clientes
FROM clientes;

-- 5 Devuelve el nombre del producto que tenga el precio de venta más caro.

SELECT id_producto, nombre, precio_venta
FROM productos
WHERE precio_venta = (SELECT max(precio_venta)FROM productos);


-- 6 Devuelve un listado indicando todas las ciudades donde hay oficinas y el número de empleados que tiene.

SELECT ofi.ciudad, COUNT(empl.id_empleado) numero_empleados
FROM oficinas ofi
JOIN empleados empl on empl.fk_oficina = ofi.id_oficina
GROUP BY ofi.ciudad;



-- 7 Devuelve un listado con el código de pedido, código de cliente, fecha esperada y fecha de entrega de los pedidos que no han sido entregados a tiempo.

SELECT id_pedido, fk_cliente, fecha_esperada, fecha_entrega
FROM pedidos
WHERE DATEDIFF(fecha_entrega, fecha_esperada) > 0
OR fecha_entrega IS NULL and DATEDIFF(fecha_esperada, current_date) < 0;



-- 8 Devuelve un listado de los productos que nunca han aparecido en un pedido.

SELECT p.id_producto, p.nombre
FROM productos p
LEFT JOIN detalles_pedido dp ON p.id_producto = dp.fk_producto
WHERE dp.fk_producto IS NULL;


-- 9 Calcula el número de clientes que no tiene asignado representante de ventas.

SELECT COUNT(id_cliente) Numero_clientes_sin_representante
FROM clientes
WHERE fk_empleado_rep_ventas IS NULL;

-- 10 Devuelve un listado con el nombre, apellidos y puesto de aquellos empleados que no sean representantes de ventas.

SELECT nombre, apellido1, apellido2, puesto
FROM empleados
WHERE puesto != "Representante Ventas";


-- 11 Devuelve un listado con todos los clientes que sean de la ciudad de Madrid y cuyo representante de ventas tenga el código de empleado 11 o 30.

SELECT id_cliente, nombre_cliente, ciudad, fk_empleado_rep_ventas representante
FROM clientes
WHERE ciudad = "Madrid" and (fk_empleado_rep_ventas = 11 or fk_empleado_rep_ventas = 30);



-- 12 Devuelve el nombre del puesto, nombre, apellidos y email del jefe de la empresa.

SELECT id_empleado, puesto, nombre, apellido1, apellido2, email 
FROM empleados
WHERE fk_jefe IS NULL;


-- 13 Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago, utilizando una subconsulta
-- 14 Devuelve un listado con todos los pagos que se realizaron en el año 2008 mediante Paypal. Ordene el resultado de mayor a menor.

SELECT forma_pago, fecha_pago
FROM pagos
WHERE YEAR(fecha_pago) = 2008 AND forma_pago = "Paypal"
ORDER BY total desc;


-- 15 Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente, utilizando una subconsulta
-- 16 Muestra el nombre de los clientes que hayan realizado pagos junto con el nombre de sus representantes de ventas.

SELECT DISTINCT cl.id_cliente, cl.nombre_cliente, emp.nombre Nombre_representante, emp.apellido1, emp.apellido2
FROM clientes cl
INNER JOIN empleados emp ON cl.fk_empleado_rep_ventas = emp.id_empleado
INNER JOIN pagos p ON cl.id_cliente = p.fk_cliente
WHERE p.fk_cliente IS NOT NULL;


-- 17 Devuelve el nombre del producto del que se han vendido más unidades. (Tenga en cuenta que tendrá que calcular cuál es el número total de unidades que se han vendido de cada producto a partir de los datos de la tabla detalle_pedido)



-- 18 Devuelve un listado que muestre los empleados que no tienen una oficina asociada y los que no tienen un cliente asociado.

SELECT DISTINCT emp.nombre, emp.apellido1, cl.nombre_cliente, emp.fk_oficina
FROM empleados emp 
LEFT JOIN clientes cl ON cl.fk_empleado_rep_ventas = emp.id_empleado
WHERE emp.fk_oficina IS NULL OR cl.id_cliente IS NULL;


-- 20 ¿Cuántos clientes existen con domicilio en la ciudad de Madrid?

SELECT COUNT(id_cliente)
FROM clientes
WHERE ciudad = "Madrid";



-- 21 Devuelve un listado con el código de oficina y la ciudad donde hay oficinas.

SELECT oficina, ciudad
FROM oficinas;



-- 22 Devuelve un listado con los datos de los empleados que no tienen clientes asociados y el nombre de su jefe asociado.

SELECT emp.nombre, emp.apellido1, cl.nombre_cliente, j.nombre nombre_jefe
FROM empleados emp 
LEFT JOIN clientes cl ON cl.fk_empleado_rep_ventas = emp.id_empleado
LEFT JOIN empleados j ON j.id_empleado = emp.fk_jefe
WHERE cl.id_cliente IS NULL;


-- 23 Devuelve el producto que más unidades tiene en stock.
-- 24 Muestra el nombre de los clientes que no hayan realizado pagos junto con el nombre de sus representantes de ventas.
-- 25 Devuelve un listado con la ciudad y el teléfono de las oficinas de España.

SELECT oficina, ciudad, telefono
FROM oficinas
WHERE pais = "españa";



-- 26 La facturación que ha tenido la empresa en toda la historia, indicando la base imponible, el IVA y el total facturado. La base imponible se calcula sumando el coste del producto por el número de unidades vendidas de la tabla detalle_pedido. El IVA es el 21 % de la base imponible, y el total la suma de los dos campos anteriores.

SELECT (cantidad * precio_unidad) base_imponible,
(cantidad * precio_unidad) * 0.21 iva,
(cantidad * precio_unidad) * 1.21 total
FROM detalles_pedido;

-- con subconsulta
select base base_imponible, base * 0.21 iva, base * 1.21 total
from (select sum(cantidad * precio_unidad) base
      from detalles_pedido) facturado;




-- 27 Devuelve un listado con el nombre, apellidos y email de los empleados cuyo jefe tiene un código de jefe igual a 7.

SELECT id_empleado, puesto, nombre, apellido1, apellido2, email 
FROM empleados
WHERE fk_jefe = 7;


-- 28 Lista la dirección de las oficinas que tengan clientes en Fuenlabrada.

SELECT DISTINCT ofi.linea_direccion1, ofi.linea_direccion2
FROM oficinas ofi
INNER JOIN empleados emp ON ofi.id_oficina = emp.fk_oficina
INNER JOIN clientes cl ON emp.id_empleado = cl.fk_empleado_rep_ventas
WHERE cl.ciudad = 'Fuenlabrada';

-- 29 Devuelve un listado de todos los pedidos que fueron rechazados en 2009.

SELECT id_pedido, estado, fecha_pedido
FROM pedidos
WHERE estado = "Rechazado" AND YEAR(fecha_pedido) = 2009;


-- 30 Devuelve un listado con todas las formas de pago que aparecen en la tabla pago. Tenga en cuenta que no deben aparecer formas de pago repetidas.

SELECT DISTINCT forma_pago
FROM pagos;

-- 31 Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.

select distinct id_cliente, nombre_cliente
from clientes
left join pagos p on p.fk_cliente = id_cliente
where p.id_transaccion is null;


-- 32 Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago.

select distinct id_cliente, nombre_cliente
from clientes
left join pagos p on p.fk_cliente = id_cliente
left join pedidos ped on ped.fk_cliente = id_cliente
where p.id_transaccion is null or ped.id_pedido is not null;


-- 33 Calcula la suma de la cantidad total de todos los productos que aparecen en cada uno de los pedidos.

select fk_pedido id_pedido, sum(cantidad) cantidades
from detalles_pedido
group by fk_pedido;


-- 34 Devuelve un listado de las diferentes gamas de producto que ha comprado cada cliente.
-- 35 Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado.
-- 36 Devuelve un listado con los distintos estados por los que puede pasar un pedido.

SELECT DISTINCT estado
FROM pedidos;


-- 37 Devuelve un listado con todos los productos que pertenecen a la gama Ornamentales y que tienen más de 100 unidades en stock. El listado deberá estar ordenado por su precio de venta, mostrando en primer lugar los de mayor precio.

SELECT id_producto, nombre, fk_gama, cantidad_en_stock, precio_venta
FROM productos
WHERE fk_gama = 4 AND cantidad_en_stock > 100
ORDER BY  precio_venta desc;



-- 38 Calcula el precio de venta del producto más caro y más barato en una misma consulta.

SELECT MAX(precio_venta) precio_mas_caro, 
       MIN(precio_venta) precio_mas_barato
FROM productos;


-- 39 Devuelve el nombre de los clientes y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.

SELECT cl.id_cliente, cl.nombre_cliente, emp.nombre Nombre_representante, emp.apellido1, emp.apellido2, ofi.ciudad
FROM clientes cl
INNER JOIN empleados emp ON cl.fk_empleado_rep_ventas = emp.id_empleado
INNER JOIN oficinas ofi ON emp.fk_oficina = ofi.id_oficina;


-- 40 Devuelve el nombre de los representantes de ventas y el número de clientes al que atiende cada uno.
-- 41 Devuelve el nombre del cliente, el nombre y primer apellido de su representante de ventas y el número de teléfono de la oficina del representante de ventas, de aquellos clientes que no hayan realizado ningún pago.
-- 42 Devuelve el nombre de los clientes que hayan hecho pedidos en 2008 ordenados alfabéticamente de menor a mayor.

SELECT cl.nombre_cliente, fecha_pedido
FROM clientes cl
INNER JOIN pedidos p ON p.fk_cliente = cl.id_cliente
WHERE YEAR(fecha_pedido) = 2008;


-- 43 Devuelve el nombre, los apellidos y el email de los empleados que están a cargo de Alberto Soria.
-- 44 Devuelve un listado de los productos que han aparecido en un pedido alguna vez.


SELECT DISTINCT pr.id_producto, pr.nombre, det.fk_pedido
FROM productos pr
INNER JOIN detalles_pedido det ON det.fk_producto = pr.id_producto;



-- 45 Devuelve el nombre de los clientes que han hecho pagos y el nombre de sus representantes junto con la ciudad de la oficina a la que pertenece el representante.


SELECT DISTINCT cl.id_cliente, cl.nombre_cliente, emp.nombre Nombre_representante, emp.apellido1, emp.apellido2, ofi.ciudad
FROM clientes cl
INNER JOIN empleados emp ON cl.fk_empleado_rep_ventas = emp.id_empleado
INNER JOIN pagos p ON cl.id_cliente = p.fk_cliente
INNER JOIN oficinas ofi ON emp.fk_oficina = ofi.id_oficina;
WHERE p.fk_cliente IS NOT NULL;


-- 46 Devuelve un listado de los 20 productos más vendidos y el número total de unidades que se han vendido de cada uno. El listado deberá estar ordenado por el número total de unidades vendidas.
-- 47 Devuelve el listado de clientes donde aparezca el nombre del cliente, el nombre y primer apellido de su representante de ventas y la ciudad donde está su oficina.

SELECT cl.id_cliente, cl.nombre_cliente, emp.nombre Nombre_representante, emp.apellido1, emp.apellido2, ofi.ciudad
FROM clientes cl
INNER JOIN empleados emp ON cl.fk_empleado_rep_ventas = emp.id_empleado
INNER JOIN oficinas ofi ON emp.fk_oficina = ofi.id_oficina;


-- 48 Devuelve un listado con el código de cliente de aquellos clientes que realizaron algún pago en 2008. Tenga en cuenta que deberá eliminar aquellos códigos de cliente que aparezcan repetidos. Resuelva la consulta: Utilizando la función YEAR de MySQL., Utilizando la función DATE_FORMAT de MySQL., Sin utilizar ninguna de las funciones anteriores.

SELECT DISTINCT fk_cliente
FROM pagos
WHERE fecha_pago BETWEEN '2008-01-01' AND '2008-12-31';


-- 49 Obtén un listado con el nombre de cada cliente y el nombre y apellido de su representante de ventas.

SELECT cl.id_cliente, cl.nombre_cliente, emp.nombre Nombre_representante, emp.apellido1, emp.apellido2
FROM clientes cl
INNER JOIN empleados emp ON cl.fk_empleado_rep_ventas = emp.id_empleado;



-- 50 Calcula la fecha del primer y último pago realizado por cada uno de los clientes. El listado deberá mostrar el nombre y los apellidos de cada cliente.
-- 51 Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado. (Sin utilizar INNER JOIN).
-- 52 Devuelve un listado con el nombre de los empleados junto con el nombre de sus jefes.
-- 53 ¿Cuántos pedidos hay en cada estado? Ordena el resultado de forma descendente por el número de pedidos.

SELECT COUNT(id_pedido), estado
FROM pedidos
GROUP BY estado;


-- 54 Devuelve las oficinas donde no trabajan ninguno de los empleados que hayan sido los representantes de ventas de algún cliente que haya realizado la compra de algún producto de la gama Frutales.
-- 55 Devuelve un listado con el nombre de los todos los clientes españoles.

SELECT id_cliente, nombre_cliente, pais 
FROM clientes
WHERE pais = "spain";



-- 56 Devuelve un listado que muestre solamente los empleados que no tienen un cliente asociado junto con los datos de la oficina donde trabajan.
-- 57 Devuelve el producto que menos unidades tiene en stock.
-- 58 Calcula cuántos clientes tiene cada una de las ciudades que empiezan por M

SELECT ciudad, COUNT(id_cliente) total_clientes
FROM clientes
WHERE ciudad LIKE "M%"
GROUP BY ciudad;


-- 59 Devuelve un listado de todos los pedidos que han sido entregados en el mes de enero de cualquier año.

SELECT id_pedido, estado, fecha_entrega
FROM pedidos
WHERE estado = "Entregado" AND MONTH(fecha_entrega) = 01;


-- 60 ¿Cuál fue el pago medio en 2009?

SELECT AVG(total)
FROM pagos
WHERE YEAR(fecha_pago) = 2009;


-- 61 Devuelve el nombre del cliente con mayor límite de crédito.
-- 62 Devuelve el listado de clientes indicando el nombre del cliente y cuántos pedidos ha realizado. Tenga en cuenta que pueden existir clientes que no han realizado ningún pedido.
-- 63 Devuelve un listado de los productos que nunca han aparecido en un pedido. El resultado debe mostrar el nombre y la descripción.
-- 64 Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente.
-- 65 Devuelve un listado que muestre el nombre de cada empleados, el nombre de su jefe y el nombre del jefe de sus jefe.

SELECT emp.nombre empleado, j1.nombre jefe, j2.nombre jefe_del_jefe
FROM empleados emp
LEFT JOIN empleados j1 ON emp.fk_jefe = j1.id_empleado
LEFT JOIN empleados j2 ON j1.fk_jefe = j2.id_empleado;


-- 66 Muestre la suma total de todos los pagos que se realizaron para cada uno de los años que aparecen en la tabla pagos.

SELECT YEAR(fecha_pago) Anio, SUM(total) pagos_anual
FROM pagos
GROUP BY YEAR(fecha_pago)
ORDER BY anio;

-- 67 Devuelve un listado que muestre solamente los clientes que no han realizado ningún pedido.
-- 68 Devuelve el nombre del cliente con mayor límite de crédito utilizando una subconsulta
-- 69 Devuelve un listado con el código de pedido, código de cliente, fecha esperada y fecha de entrega de los pedidos cuya fecha de entrega ha sido al menos dos días antes de la fecha esperada. Utilizando la función ADDDATE de MySQL., Utilizando la función DATEDIFF de MySQL., ¿Sería posible resolver esta consulta utilizando el operador de suma + o resta -?

SELECT id_pedido, fk_cliente, fecha_esperada, fecha_entrega
FROM pedidos
WHERE fecha_entrega <= ADDDATE(fecha_esperada, INTERVAL -2 DAY);

-- 70 Devuelve el nombre, apellido1 y cargo de los empleados que no representen a ningún cliente.
-- 71 Devuelve el nombre del producto que tenga el precio de venta más caro utilizando una subconsulta
-- 72 Devuelve un listado con los nombres de los clientes y el total pagado por cada uno de ellos. Tenga en cuenta que pueden existir clientes que no han realizado ningún pago.
-- 73 ¿Cuántos clientes tiene cada país?

SELECT pais, count(id_cliente) Num_clientes
FROM clientes
GROUP BY pais;



-- 75 Lista las ventas totales de los productos que hayan facturado más de 3000 euros. Se mostrará el nombre, unidades vendidas, total facturado y total facturado con impuestos (21% IVA).
-- 76 Calcula el número de productos diferentes que hay en cada uno de los pedidos.

SELECT COUNT(DISTINCT fk_producto) productos , fk_pedido 
FROM detalles_pedido
GROUP BY fk_pedido;



-- 77 ¿Cuántos empleados hay en la compañía?

SELECT COUNT(id_empleado)
FROM empleados;


-- 78 Devuelve el nombre de los clientes a los que no se les ha entregado a tiempo un pedido.

SELECT cl.nombre_cliente, p.fecha_esperada, p.fecha_entrega
FROM clientes cl
INNER JOIN pedidos p ON p.fk_cliente = cl.id_cliente
WHERE p.fecha_entrega > p.fecha_esperada;


-- 79 Devuelve un listado que muestre solamente los empleados que no tienen una oficina asociada.


SELECT nombre, apellido1, apellido2, fk_oficina
FROM empleados
WHERE fk_oficina IS NULL;



-- *** Vistas ***
-- 80 Escriba una vista que se llame listado_pagos_clientes que muestre un listado donde aparezcan todos los clientes y los pagos que ha realizado cada uno de ellos. La vista deberá tener las siguientes columnas: nombre y apellidos del cliente concatenados, teléfono, ciudad, pais, fecha_pago, total del pago, id de la transacción
-- 81 Escriba una vista que se llame listado_pedidos_clientes que muestre un listado donde aparezcan todos los clientes y los pedidos que ha realizado cada uno de ellos. La vista deáber tener las siguientes columnas: nombre y apellidos del cliente concatendados, teléfono, ciudad, pais, código del pedido, fecha del pedido, fecha esperada, fecha de entrega y la cantidad total del pedido, que será la suma del producto de todas las cantidades por el precio de cada unidad, que aparecen en cada línea de pedido.
-- 82 Utilice las vistas que ha creado en los pasos anteriores para devolver un listado de los clientes de la ciudad de Madrid que han realizado pagos.
-- 83 Utilice las vistas que ha creado en los pasos anteriores para devolver un listado de los clientes que todavía no han recibido su pedido.
-- 84 Utilice las vistas que ha creado en los pasos anteriores para calcular el número de pedidos que se ha realizado cada uno de los clientes.
-- 85 Utilice las vistas que ha creado en los pasos anteriores para calcular el valor del pedido máximo y mínimo que ha realizado cada cliente.

