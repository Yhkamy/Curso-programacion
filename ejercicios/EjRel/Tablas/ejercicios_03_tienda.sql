-- BBDD 03_tienda
-- Lista el nombre de todos los productos que hay en la tabla producto.

select producto
from productos;

-- Lista los nombres y los precios de todos los productos de la tabla producto.

select producto, precio
from productos;

-- Lista todas las columnas de la tabla producto.

select id_producto, producto, precio, fk_fabricante
from productos;

-- Lista el nombre de los productos, el precio en euros y el precio en dólares estadounidenses (USD).

SELECT id_producto, producto nombre_producto, precio precio_eur, round(precio * 1.08, 2) AS precio_usd 
FROM productos;

-- Lista el nombre de los productos, el precio en euros y el precio en dólares estadounidenses (USD). Utiliza los siguientes alias para las columnas: nombre de producto, euros, dólares.

SELECT id_producto, producto nombre_producto, precio precio_eur, round(precio * 1.08, 2) AS precio_usd 
FROM productos;

-- Lista los nombres y los precios de todos los productos de la tabla producto, convirtiendo los nombres a mayúscula.

SELECT id_producto, UPPER(producto), precio
FROM productos;

-- Lista los nombres y los precios de todos los productos de la tabla producto, convirtiendo los nombres a minúscula.

SELECT id_producto, LOWER(producto), precio
FROM productos;

-- Lista el nombre de todos los fabricantes en una columna, y en otra columna obtenga en mayúsculas los dos primeros caracteres del nombre del fabricante.

select id_fabricante, fabricante, upper(substring(fabricante, 1, 2)) iniciales
from fabricantes;

-- Lista los nombres y los precios de todos los productos de la tabla producto, redondeando el valor del precio.

select id_producto, producto, ROUND(precio)
from productos;

-- Lista los nombres y los precios de todos los productos de la tabla producto, truncando el valor del precio para mostrarlo sin ninguna cifra decimal.

select id_producto, producto, TRUNCATE(precio, 0)
from productos;

-- Lista el código de los fabricantes que tienen productos en la tabla producto.

select producto, fk_fabricante
from productos;

-- Lista el código de los fabricantes que tienen productos en la tabla producto, eliminando los códigos que aparecen repetidos.

SELECT DISTINCT fk_fabricante 
FROM productos;

-- Lista los nombres de los fabricantes ordenados de forma ascendente.

SELECT id_fabricante, fabricante 
FROM fabricantes 
ORDER BY fabricante ASC;

-- Lista los nombres de los fabricantes ordenados de forma descendente.

SELECT id_fabricante, fabricante 
FROM fabricantes 
ORDER BY fabricante DESC;

-- Lista los nombres de los productos ordenados en primer lugar por el nombre de forma ascendente y en segundo lugar por el precio de forma descendente.

SELECT id_producto, producto, precio
FROM productos
ORDER BY producto ASC, precio DESC;

-- Devuelve una lista con las 5 primeras filas de la tabla fabricante.

SELECT id_fabricante, fabricante 
FROM fabricantes 
LIMIT 5;

-- Devuelve una lista con 2 filas a partir de la cuarta fila de la tabla fabricante. La cuarta fila también se debe incluir en la respuesta.

SELECT fabricante, id_fabricante
FROM fabricantes 
LIMIT 2 OFFSET 3;

-- Lista el nombre y el precio del producto más barato. (Utilice solamente las cláusulas ORDER BY y LIMIT)

SELECT id_producto, producto, precio
FROM productos
ORDER BY precio ASC
LIMIT 1;


-- Lista el nombre y el precio del producto más caro. (Utilice solamente las cláusulas ORDER BY y LIMIT)

SELECT id_producto, producto, precio
FROM productos
ORDER BY precio DESC
LIMIT 1;

-- Lista el nombre de todos los productos del fabricante cuyo código de fabricante es igual a 2.

SELECT id_producto, producto, fk_fabricante
FROM productos
WHERE fk_fabricante = 2;

-- Lista el nombre de los productos que tienen un precio menor o igual a 120€.

SELECT id_producto, producto, precio
FROM productos
WHERE precio <= 120;

-- Lista el nombre de los productos que tienen un precio mayor o igual a 400€.

SELECT id_producto, producto, precio
FROM productos
WHERE precio >= 400;

-- Lista el nombre de los productos que no tienen un precio mayor o igual a 400€.

SELECT id_producto, producto, precio
FROM productos
WHERE precio < 400;

-- Lista todos los productos que tengan un precio entre 80€ y 300€. Sin utilizar el operador BETWEEN.

SELECT id_producto, producto, precio
FROM productos
WHERE precio > 80 AND precio < 300;

-- Lista todos los productos que tengan un precio entre 60€ y 200€. Utilizando el operador BETWEEN.

SELECT id_producto, producto, precio
FROM productos
WHERE precio BETWEEN  60 AND 200;

-- Lista todos los productos que tengan un precio mayor que 200€ y que el código de fabricante sea igual a 6.

SELECT id_producto, producto, precio, fk_fabricante
FROM productos
WHERE precio > 200 AND fk_fabricante = 6;

-- Lista todos los productos donde el código de fabricante sea 1, 3 o 5. Sin utilizar el operador IN.

SELECT id_producto, producto, precio, fk_fabricante
FROM productos
WHERE fk_fabricante = 1 OR fk_fabricante = 3 OR fk_fabricante = 5;

-- Lista todos los productos donde el código de fabricante sea 1, 3 o 5. Utilizando el operador IN.

SELECT id_producto, producto, precio, fk_fabricante
FROM productos
WHERE fk_fabricante IN (1,3,5);

-- Lista el nombre y el precio de los productos en céntimos (Habrá que multiplicar por 100 el valor del precio). Cree un alias para la columna que contiene el precio que se llame céntimos.

SELECT id_producto, producto ,precio , precio * 100 AS precio_centimos
FROM productos;

-- Lista los nombres de los fabricantes cuyo nombre empiece por la letra S.

SELECT id_fabricante, fabricante 
FROM fabricantes 
WHERE fabricante like "s%";

-- Lista los nombres de los fabricantes cuyo nombre termine por la vocal e.

SELECT id_fabricante, fabricante 
FROM fabricantes 
WHERE fabricante like "%e";


-- Lista los nombres de los fabricantes cuyo nombre contenga el carácter w.

SELECT id_fabricante, fabricante 
FROM fabricantes 
WHERE fabricante LIKE "%w%";


-- Lista los nombres de los fabricantes cuyo nombre sea de 4 caracteres.

SELECT id_fabricante, fabricante 
FROM fabricantes 
WHERE CHAR_LENGTH(fabricante) = 4;

-- Devuelve una lista con el nombre de todos los productos que contienen la cadena Portátil en el nombre.

select id_producto, producto, precio
from productos
where lower(producto) like '%portatil%';

-- Devuelve una lista con el nombre de todos los productos que contienen la cadena Monitor en el nombre y tienen un precio inferior a 215 €.

select id_producto, producto, precio
from productos
where lower(producto) like '%monitor%' and precio < 215;

-- Lista el nombre y el precio de todos los productos que tengan un precio mayor o igual a 180€. Ordene el resultado en primer lugar por el precio (en orden descendente) y en segundo lugar por el nombre (en orden ascendente).

SELECT id_producto, producto, precio
FROM productos
WHERE precio >= 180
ORDER BY precio DESC, producto ASC;

