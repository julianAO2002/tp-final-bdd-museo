-- =====================================================================
-- TP Final - Base de Datos (FCyT - UADER)
-- Consultas A a F de la base "museo"
-- Motor: PostgreSQL
--
-- Ejecutar después de 04_carga_datos.sql y 05_funciones.sql: cada
-- consulta se resuelve llamando a su función, para no repetir su código.
-- Las funciones de C, E y F leen las vistas de 03_vistas.sql.
--
-- Las consultas A, B y D reciben un dato particular (año, restaurador,
-- autor): cambiar el valor que se pasa a la función para consultar otro.
--
-- Criterio de período: en A, una restauración pertenece al año en que
-- ingresó la obra (fecha_ingreso). En C y F, una obra cuenta como
-- restaurada en "los últimos 6 meses" o en "el último año" cuando su
-- restauración terminó en ese período (fecha_fin); las restauraciones en
-- curso no se cuentan. Los períodos relativos a hoy se calculan restando
-- días a CURRENT_DATE: 6 meses = 180 días, 1 año = 365 días, 5 años =
-- 1825 días.
-- =====================================================================

-- ---------------------------------------------------------------------
-- A) Obras que hayan sufrido restauraciones en un año particular.
-- Año consultado: 2023.
-- ---------------------------------------------------------------------
SELECT * FROM fn_obras_restauradas_en_anio(2023);

-- ---------------------------------------------------------------------
-- B) De un restaurador en particular, la cantidad de obras de cada
-- sector que ha restaurado (sector = sensibilidad de la obra).
-- Restaurador consultado: DNI 30111222.
-- ---------------------------------------------------------------------
SELECT * FROM fn_obras_por_sector_de_restaurador(30111222);

-- ---------------------------------------------------------------------
-- C) Empleados que hayan restaurado por lo menos 5 obras en los
-- últimos 6 meses.
-- ---------------------------------------------------------------------
SELECT * FROM fn_restauradores_ultimos_6_meses();

-- ---------------------------------------------------------------------
-- D) Datos y ubicación actual de las copias de las obras de un autor
-- en particular. El tipo de sala indica si la copia está exhibida
-- ('muestra') o almacenada ('almacenamiento').
-- Autor consultado: id_autor 1 (Leonardo da Vinci). Se usa el id
-- porque nombre y apellido no son clave y podrían repetirse.
-- ---------------------------------------------------------------------
SELECT * FROM fn_copias_de_autor(1);

-- ---------------------------------------------------------------------
-- E) Cantidad de obras almacenadas en cada sala de almacenamiento, sin
-- contar las copias.
-- ---------------------------------------------------------------------
SELECT * FROM fn_originales_por_sala();

-- ---------------------------------------------------------------------
-- F) Datos de los empleados con más de 5 años de antigüedad que hayan
-- restaurado, por lo menos, 5 obras en el último año.
-- ---------------------------------------------------------------------
SELECT * FROM fn_restauradores_antiguos_ultimo_anio();
