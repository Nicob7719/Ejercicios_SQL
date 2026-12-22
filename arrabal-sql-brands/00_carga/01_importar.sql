-- DBeaver: conecta a DuckDB con un fichero persistente, por ejemplo brands.duckdb.
-- CAMBIA la ruta del ejemplo por tu ruta absoluta (barras /).
-- Ejecuta primero el SELECT, después CREATE TABLE, por separado.
SELECT *
FROM read_parquet('C:\Users\Empleo1.LAPTOP-2O8K1UJQ\Documents\bootcamp\Data Analyst bootcamp\Sesiones\SQL\Ejercicios\arrabal-sql-brands\Ejercicios_SQL\arrabal-sql-brands\data\daily_data.parquet')
LIMIT 5;

-- Carga física de la tabla. Ejecutar una sola vez (falla si ya existe).
CREATE TABLE activity AS
SELECT *
FROM read_parquet('C:\Users\Empleo1.LAPTOP-2O8K1UJQ\Documents\bootcamp\Data Analyst bootcamp\Sesiones\SQL\Ejercicios\arrabal-sql-brands\Ejercicios_SQL\arrabal-sql-brands\data\daily_data.parquet');
-- Si ya existe, NO vuelvas a cargar: ejecuta las comprobaciones.
