# CTE, funciones ventana y reporte

Resuelve los ejercicios en el archivo SQL asociado. Ejecuta cada consulta por separado (Ctrl+Enter en DBeaver). Antes de consultar la pista, intenta descomponer el problema. Explica el significado del resultado, no solo el SQL.

## E31
Obtén por marca y mes de 2022 las cuentas observadas y NGR (GBP).

**Pista:** DATE_TRUNC y GROUP BY. No sumes cuentas mensuales para obtener cuentas anuales.

## E32
Añade a la serie mensual de NGR la diferencia absoluta respecto al mes anterior, por marca.

**Pista:** LAG(ngr) OVER(PARTITION BY brandid ORDER BY mes); enero tendrá NULL.

## E33
Calcula NGR acumulado en cada marca durante 2022, por mes.

**Pista:** SUM(ngr) OVER ... ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW.

## E34
Ordena los meses por número de cuentas con apuesta dentro de cada marca en 2022. Mantén empates mediante DENSE_RANK.

**Pista:** Cuenta DISTINCT condicional; función ventana sobre la agregación.

## E35
Calcula días con apuesta por cuenta en 2022 y resume por marca el porcentaje de cuentas con 1, 2–10, 11 o más días, y 0 días. Esto describe frecuencia observada, no diagnostica adicción.

**Pista:** Primero una fila por cuenta-marca; después CASE para tramos y porcentajes.

## E36
Construye una tabla final comparativa para 2022: nombre de marca, cuentas observadas, cuentas con apuesta, importe apostado, GGR, bonos, NGR y NGR por cuenta observada. Añade nota de alcance del extracto.

**Pista:** CTE de KPIs y JOIN a dim_brand; NULLIF; unidad monetaria GBP.
