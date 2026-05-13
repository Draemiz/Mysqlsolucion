-- =====================================================
-- TALLER PRACTICO DE SQL
-- PostgreSQL y MySQL
-- Base de datos: ejercicios_bdd
-- =====================================================


-- =====================================================
-- PARTE 1: CREAR LA TABLA
-- =====================================================

-- Eliminar base de datos si existe
DROP DATABASE IF EXISTS ejercicios_bdd;

-- Crear base de datos
CREATE DATABASE ejercicios_bdd;

-- Usar base de datos
USE ejercicios_bdd;

-- Crear tabla estudiantes
CREATE TABLE estudiantes (
    id_estudiante INT PRIMARY KEY,
    nombres VARCHAR(50),
    apellidos VARCHAR(50),
    edad INT,
    curso VARCHAR(50),
    fecha_registro VARCHAR(10)
);


-- =====================================================
-- PARTE 2: LLAVE PRIMARIA
-- =====================================================

-- La llave primaria ya fue creada en:
-- id_estudiante INT PRIMARY KEY


-- =====================================================
-- PARTE 3: INSERCION DE DATOS
-- =====================================================

INSERT INTO estudiantes
VALUES (2, 'Juan', 'Perez', 20, 'Bases de datos', '2026-05-12');

INSERT INTO estudiantes
VALUES (2, 'Raul', 'Ortiz', 18, 'Redes', '2026-05-12');

INSERT INTO estudiantes
VALUES (3, 'Lucia', 'Morales', 26, 'Base de Datos', '2026-05-12');

INSERT INTO estudiantes
VALUES (4, 'Miguel', 'Fernandez', 23, 'Sistemas', '2026-05-12');

INSERT INTO estudiantes
VALUES (5, 'Olga', 'Ruiz', 29, 'Base de Datos', '2026-05-12');

INSERT INTO estudiantes
VALUES (6, 'Sofia', 'Perez', 22, 'Programacion', '2024-06-19');

INSERT INTO estudiantes
VALUES (7, 'Jorge', 'Diaz', 28, 'Sistemas', '2022-04-24');

INSERT INTO estudiantes
VALUES (8, 'Maria', 'Cadena', 25, 'Redes', '2019-10-07');

INSERT INTO estudiantes
VALUES (9, 'Pedro', 'Rodriguez', 19, 'Redes', '2015-11-11');

INSERT INTO estudiantes
VALUES (10, 'Ana', 'Baez', 21, 'Programacion', '2023-08-15');


-- =====================================================
-- PARTE 4: CONSULTAS SELECT
-- =====================================================

-- Mostrar todos los registros
SELECT * FROM estudiantes;

-- Mostrar únicamente nombres y curso
SELECT nombres, curso
FROM estudiantes;

-- Mostrar estudiantes mayores de 18 años
SELECT *
FROM estudiantes
WHERE edad > 18;

-- Mostrar estudiantes entre 18 y 25 años
SELECT *
FROM estudiantes
WHERE edad >= 18 AND edad <= 25;

-- Mostrar estudiantes del curso Base de Datos
SELECT *
FROM estudiantes
WHERE curso = 'Base de Datos';

-- Mostrar estudiantes registrados después de 2026-03-01
SELECT *
FROM estudiantes
WHERE fecha_registro > '2026-03-01';

-- Mostrar estudiantes registrados entre 2026-01-01 y 2026-04-30
SELECT *
FROM estudiantes
WHERE fecha_registro >= '2026-01-01'
AND fecha_registro <= '2026-04-30';


-- =====================================================
-- PARTE 5: UPDATE
-- =====================================================

-- Cambiar fecha
UPDATE estudiantes
SET fecha_registro = '2026-01-10'
WHERE id_estudiante = 2;

-- Cambiar fecha
UPDATE estudiantes
SET fecha_registro = '2023-04-19'
WHERE id_estudiante = 3;

-- Cambiar fecha
UPDATE estudiantes
SET fecha_registro = '2025-12-02'
WHERE id_estudiante = 4;

-- Cambiar fecha
UPDATE estudiantes
SET fecha_registro = '2018-03-03'
WHERE id_estudiante = 5;

-- Cambiar varios campos al mismo tiempo
UPDATE estudiantes
SET nombres = 'Pedro',
    apellidos = 'Picapiedra',
    curso = 'Plataformas Low-Code'
WHERE id_estudiante = 1;


-- =====================================================
-- PARTE 6: DELETE
-- =====================================================

-- Eliminar por ID
DELETE FROM estudiantes
WHERE id_estudiante = 10;

-- Eliminar por curso
DELETE FROM estudiantes
WHERE curso = 'Plataformas Low-Code';

-- Eliminar por fecha
DELETE FROM estudiantes
WHERE fecha_registro <= '2026-02-14';


-- =====================================================
-- PARTE 7: MODIFICACION DE LA TABLA
-- =====================================================

-- Agregar nueva columna correo
ALTER TABLE estudiantes
ADD COLUMN correo VARCHAR(100);


-- =====================================================
-- PARTE 8: ACTUALIZACION DE SCRIPTS
-- =====================================================

-- Modificacion de la sentencia INSERT

INSERT INTO estudiantes
VALUES
(11, 'Nestor', 'Bravo', 22, 'Sistemas', '2024-06-19', 'nestor@gmail.com'),

(12, 'Roberto', 'Paredes', 28, 'Inteligencia Artificial', '2022-04-24', 'roberto@hotmail.com'),

(13, 'Victoria', 'Hernandez', 25, 'Base de Datos', '2019-01-07', 'victoriadoyahoo.com'),

(14, 'Paula', 'Vasquez', 19, 'Sistemas', '2015-11-11', 'paula@hotmail.com'),

(15, 'Hector', 'Suarez', 31, 'DevOps', '2025-09-18', 'hector@gmail.com');


-- Modificacion de la sentencia UPDATE

UPDATE estudiantes
SET correo = 'correoPrueba@hotmail.com'
WHERE id_estudiante IN (6, 9);


-- Modificacion de la sentencia DELETE

DELETE FROM estudiantes
WHERE correo = 'correoPrueba@hotmail.com';


-- Modificacion de la sentencia SELECT

SELECT *
FROM estudiantes
WHERE correo = 'correoPrueba@hotmail.com';


-- =====================================================
-- PARTE 9: CONSULTAS CON FECHAS
-- =====================================================

-- Mostrar estudiantes registrados después del 2026-02-01
SELECT *
FROM estudiantes
WHERE fecha_registro > '2026-02-01';

-- Mostrar estudiantes registrados hasta el 2026-05-01
SELECT *
FROM estudiantes
WHERE fecha_registro < '2026-05-01';

-- Mostrar estudiantes registrados entre dos fechas
SELECT *
FROM estudiantes
WHERE fecha_registro > '2023-05-01'
AND fecha_registro < '2026-05-12';

-- Mostrar estudiantes registrados exactamente el 13
SELECT *
FROM estudiantes
WHERE fecha_registro = '2026-03-15';

-- Mostrar estudiantes de programacion
SELECT *
FROM estudiantes
WHERE curso = 'Programacion'
AND fecha_registro > '2026-01-01';