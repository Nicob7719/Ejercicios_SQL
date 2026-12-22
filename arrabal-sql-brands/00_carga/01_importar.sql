-- DBeaver: conecta a DuckDB con un fichero persistente, por ejemplo brands.duckdb.
-- CAMBIA la ruta del ejemplo por tu ruta absoluta (barras /).
-- Ejecuta primero el SELECT, después CREATE TABLE, por separado.
SELECT *
FROM read_parquet('C:/bootcamp/arrabal-sql-brands/data/dps_2022_21_brandid_2300_301_for_candidates.parquet')
LIMIT 5;

-- Carga física de la tabla. Ejecutar una sola vez (falla si ya existe).
CREATE TABLE activity AS
SELECT *
FROM read_parquet('C:/bootcamp/arrabal-sql-brands/data/dps_2022_21_brandid_2300_301_for_candidates.parquet');
-- Si ya existe, NO vuelvas a cargar: ejecuta las comprobaciones.
