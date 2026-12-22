# Granularidad, calidad y modelado

Resuelve los ejercicios en el archivo SQL asociado. Ejecuta cada consulta por separado (Ctrl+Enter en DBeaver). Antes de consultar la pista, intenta descomponer el problema. Explica el significado del resultado, no solo el SQL.

## E19
Compara número de filas de origen, número de cuenta-días y número de cuentas-marca.

**Pista:** Usa subconsultas de DISTINCT con claves compuestas.

## E20
Comprueba si marca, cuenta y fecha son clave única. Devuelve cuántos grupos tienen más de una fila y el máximo de filas por grupo.

**Pista:** Agrupa y después filtra con HAVING o FILTER.

## E21
Cuenta nulos de accountid, summary_date, brand y tres métricas monetarias.

**Pista:** SUM(CASE WHEN x IS NULL ...) o COUNT(*) FILTER.

## E22
Cuantifica cuántas cuentas cambian de account_tier a lo largo del extracto por marca. ¿Por qué no conviene tratarlo como dato fijo de la dimensión?

**Pista:** COUNT(DISTINCT account_tier) por clave; HAVING > 1.

## E23
Comprueba si los costes de bonos y depósitos están presentes en NA/Overall. Agrupa por productgroup y cuenta filas con valor no cero de cada métrica.

**Pista:** CASE WHEN bonus_costs <> 0 y deposit_gbp <> 0.

## E24
Concilia por marca NGR y depósitos entre activity y fact_account_day (diferencias esperadas 0).

**Pista:** Agrega cada origen antes de unir; JOIN con brandid.
