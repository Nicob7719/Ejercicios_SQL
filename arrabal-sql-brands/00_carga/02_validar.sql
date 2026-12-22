-- Comprueba tabla y tipos: deben ser 51 columnas.
DESCRIBE activity;
SELECT COUNT(*) AS filas, COUNT(DISTINCT accountid) AS cuentas,
       MIN(summary_date) AS inicio, MAX(summary_date) AS fin
FROM activity;
-- Resultado: 545488 filas, 2000 cuentas, 2021-01-01 a 2022-12-31.
SELECT brandid, agp_brand, COUNT(*) AS filas,
       COUNT(DISTINCT accountid) AS cuentas,
       MIN(summary_date) AS inicio, MAX(summary_date) AS fin
FROM activity
GROUP BY brandid, agp_brand ORDER BY brandid;
-- 300 Heart Bingo: 407970 filas, 1494 cuentas
-- 2300 Parimatch UK: 137518 filas, 506 cuentas
SELECT COUNT(*) FILTER (WHERE accountid IS NULL OR brandid IS NULL OR summary_date IS NULL)
       AS claves_incompletas
FROM activity;
-- Esperado: 0.
SELECT COUNT(*) AS filas_cuenta_dia
FROM (SELECT DISTINCT brandid, accountid, summary_date FROM activity);
-- Esperado: 248001.
