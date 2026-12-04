-- base de datos 04_empleados
-- 1 Devuelve un listado con los empleados y los datos de los departamentos donde trabaja cada uno.

SELECT DISTINCT id_empleado, nombre, apellido1, apellido2, id_departamento, departamento, presupuesto, gastos
FROM empleados
JOIN departamentos
WHERE fk_departamento = id_departamento;

-- 2 Devuelve un listado con los empleados y los datos de los departamentos donde trabaja cada uno. Ordena el resultado, en primer lugar por el nombre del departamento (en orden alfabético) y en segundo lugar por los apellidos y el nombre de los empleados.


SELECT DISTINCT id_empleado, nombre, apellido1, apellido2, id_departamento, departamento, presupuesto, gastos
FROM empleados
JOIN departamentos
ORDER BY departamento, apellido1, apellido2, nombre;


-- 3 Devuelve un listado con el código y el nombre del departamento, solamente de aquellos departamentos que tienen empleados.

SELECT DISTINCT id_empleado, nombre, apellido1, apellido2, id_departamento, departamento, presupuesto, gastos
FROM empleados
JOIN departamentos on fk_departamento = id_departamento;

-- 4 Devuelve un listado con el código, el nombre del departamento y el valor del presupuesto actual del que dispone, solamente de aquellos departamentos que tienen empleados.
    -- El valor del presupuesto actual lo puede calcular restando al valor del presupuesto inicial (columna presupuesto) menos el valor de los gastos que ha generado (columna gastos).
    -- Verificar el resultado en el departamento I+D si es correcto.

SELECT DISTINCT id_departamento, departamento, (presupuesto - gastos) "presupuesto actual"
FROM empleados
JOIN departamentos on fk_departamento = id_departamento;
    
-- 5 Devuelve el nombre del departamento donde trabaja el empleado que tiene el nif 38382980M.

SELECT id_departamento, departamento
FROM departamentos d
JOIN empleados e on d.id_departamento = e.fk_departamento
WHERE e.nif = "38382980M" ;

-- 6 Devuelve el nombre del departamento donde trabaja el empleado Pepe Ruiz Santana.

SELECT id_departamento, departamento
FROM departamentos d
JOIN empleados e on d.id_departamento = e.fk_departamento
WHERE (nombre, apellido1, apellido2) = ("Pepe", "Ruiz", "Santana") ;

-- 7 Devuelve un listado con los datos de los empleados que trabajan en el departamento de I+D. Ordena el resultado alfabéticamente.

SELECT id_empleado, nombre, apellido1, apellido2, id_departamento, departamento
FROM empleados
JOIN departamentos on fk_departamento = id_departamento
WHERE departamento = "I+D"
ORDER BY apellido1, apellido2, nombre;

-- 8 Devuelve un listado con los datos de los empleados que trabajan en el departamento de Sistemas, Contabilidad o I+D. Ordena el resultado alfabéticamente.

SELECT id_empleado, nombre, apellido1, apellido2, id_departamento, departamento
FROM empleados
JOIN departamentos on fk_departamento = id_departamento
WHERE departamento IN ("Sistemas", "Contabildad",  "I+D")
ORDER BY apellido1, apellido2, nombre;


-- 9 Devuelve una lista con el nombre de los empleados que tienen los departamentos que no tienen un presupuesto entre 100000 y 200000 euros.

SELECT id_empleado, nombre, apellido1, apellido2, id_departamento, departamento, presupuesto
FROM empleados
JOIN departamentos on fk_departamento = id_departamento
WHERE presupuesto NOT BETWEEN 10000 and 20000;


-- 10 Devuelve un listado con el nombre de los departamentos donde existe algún empleado cuyo segundo apellido sea NULL. Tenga en cuenta que no debe mostrar nombres de departamentos que estén repetidos.

SELECT DISTINCT id_departamento, departamento
FROM departamentos d
JOIN empleados on d.id_departamento = e.fk_departamento
WHERE apellido2 is null;


-- ****Resuelva las siguientes consultas utilizando las cláusulas LEFT JOIN y RIGHT JOIN.***
-- 11 Devuelve un listado con todos los empleados junto con los datos de los departamentos donde trabajan. Este listado también debe incluir los empleados que no tienen ningún departamento asociado.
-- 12 Devuelve un listado donde sólo aparezcan aquellos empleados que no tienen ningún departamento asociado.

SELECT id_empleado, nombre apellido1, apellido2
FROM empleados
WHERE fk_departamento IS NULL;

-- 13 Devuelve un listado donde sólo aparezcan aquellos departamentos que no tienen ningún empleado asociado.


-- 14 Devuelve un listado con todos los empleados junto con los datos de los departamentos donde trabajan. El listado debe incluir los empleados que no tienen ningún departamento asociado y los departamentos que no tienen ningún empleado asociado. Ordene el listado alfabéticamente por el nombre del departamento.
-- 15 Devuelve un listado con los empleados que no tienen ningún departamento asociado y los departamentos que no tienen ningún empleado asociado. Ordene el listado alfabéticamente por el nombre del departamento.
