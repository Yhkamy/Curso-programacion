-- *** BBDD 07_universidad ***

-- Obtener el nombre completo de los alumnos que estén cursando "Matematica Discreta"

select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2
from alumnos alu
join notas on alu.id_alumno = fk_alumno
join asignaturas asi on fk_asignatura = asi.id_asignatura
where asi.asignatura = 'Matematica Discreta';

-- Obtener el nombre completo y la nota obtenida de los alumnos que hayan cursado "Matematica Discreta"

SELECT alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2 
FROM alumnos alu
JOIN notas n ON alu.id_alumno = n.fk_alumno
JOIN asignaturas asi ON n.fk_asignatura = asi.id_asignatura
WHERE asi.asignatura = "Matematica Discreta" AND n.nota IS NOT NULL;



-- Obtener el listado de profesores de la Factultad de "Informatica"

SELECT DISTINCT p.id_profesor,p.nombre , p.apellido1, p.apellido2
FROM profesores p
join asignaturas asi on p.id_profesor = asi.fk_profesor
WHERE asi.facultad = "Informatica";


-- Obtener la cantidad de alumnos por ciudad

SELECT ciudad, COUNT(id_alumno) cant
FROM alumnos
GROUP BY ciudad;

-- Obtener el nombre completo y edad de todos los alumnos

SELECT alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, TIMESTAMPDIFF(YEAR, alu.fecha_nacimiento, CURDATE()) Edad
FROM alumnos alu;


-- Obtener las edades de los alumnos que cursan asignaturas

SELECT alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, TIMESTAMPDIFF(YEAR, alu.fecha_nacimiento, CURDATE()) Edad
FROM alumnos alu
WHERE alu.id_alumno in (SELECT DISTINCT fk_alumno FROM notas);

-- Obtener las notas medias de los alumnos por edad

SELECT TIMESTAMPDIFF(year, alu.fecha_nacimiento, CURDATE())Edad , avg(nota) nota_media
FROM alumnos alu
JOIN notas n on alu.id_alumno = n.fk_alumno
WHERE n.nota
GROUP BY edad; 

-- Cantidad de alumnos matriculados en más de dos asignaturas

SELECT count(cant) alumnos_total
FROM (
   select count(fk_asignatura) cant
   from notas
   group by fk_alumno
   having cant > 2)
cantidades;

-- Obtener los datos de los alumnos que no cursan ninguna asignatura ni tienen ninguna nota

SELECT alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2
FROM alumnos alu
LEFT JOIN notas n on alu.id_alumno = n.fk_alumno
WHERE n.fk_alumno IS NULL;


-- Cantidad de notas y media de notas de cada alumno

select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, count(nota) cant, avg(nota) media
from alumnos alu
join notas on alu.id_alumno = fk_alumno
where nota is not null
group by alu.id_alumno;

-- Listado de profesores con la cantidad de asignaturas que imparte cada uno de ellos, aunque ahora no estén impartiendo ninguna.

SELECT id_profesor, nombre, apellido1, apellido2, COUNT(id_asignatura) cant_asignaturas
FROM profesores
LEFT JOIN asignaturas on id_profesor = fk_profesor
GROUP BY id_profesor
ORDER BY cant_asignaturas desc;


-- Notas medias por asignaturas que imparte cada profesor

select alu.id_alumno, alu.nombre, alu.apellido1, alu.apellido2, count(nota) cant, avg(nota) media
from alumnos alu
join notas on alu.id_alumno = fk_alumno
where nota is not null
group by alu.id_alumno;


-- Mostrar, de la Asignatura “Programacion I”, la nota máxima, mínima y la diferencia entre ambas. 
   -- Devolver también el número de alumnos que la han cursado.
-- Obtener de Cada profesor las asignaturas que imparte, con los alumnos en cada una de ellas y su nota

-- *** Subconsultas ***
-- Cantidad de alumnos aprobados por ciudad, usando una subconsulta

-- Notas de las asignaturas de cada uno de los alumnos comparada con la nota media de la asignatura

-- Alumnos que están cursando asignaturas con los profesores de Málaga (subconsulta en JOIN)

-- Nota media por asignatura, sólo aquéllas que la nota media sea mayor a la nota media del alumnos con dni 55630078R
