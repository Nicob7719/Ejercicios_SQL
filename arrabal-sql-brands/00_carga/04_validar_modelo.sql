-- Una fila por clave en dimensiones y vista de hechos diaria.
SELECT COUNT(*) AS brands FROM dim_brand; -- 2
SELECT COUNT(*) AS cuentas FROM dim_account; -- 2000
SELECT COUNT(*) AS cuenta_dias FROM fact_account_day; -- 248001
SELECT SUM(source_rows) AS filas_origen FROM fact_account_day; -- 545488
-- Conciliación de NGR por marca (diferencia esperada = 0).
WITH raw AS (
 SELECT brandid, SUM(stl_ggr_gbp)-SUM(bonus_costs) AS ngr FROM activity GROUP BY 1
), daily AS (
 SELECT brandid, SUM(ngr_gbp) AS ngr FROM fact_account_day GROUP BY 1
)
SELECT raw.brandid, raw.ngr-daily.ngr AS diferencia
FROM raw JOIN daily USING (brandid) ORDER BY 1;
