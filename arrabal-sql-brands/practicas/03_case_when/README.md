# CASE WHEN y agregaciones condicionales

Resuelve los ejercicios en el archivo SQL asociado. Ejecuta cada consulta por separado (Ctrl+Enter en DBeaver). Antes de consultar la pista, intenta descomponer el problema. Explica el significado del resultado, no solo el SQL.

## E13
Clasifica cada fila de la vista diaria como con apuesta o sin apuesta utilizando placed_bets > 0. Muestra 20 registros.

**Pista:** CASE WHEN ... THEN ... ELSE ... END en SELECT.

## E14
Por marca, compara recuento de filas con GGR positivo, negativo y cero en 2022.

**Pista:** SUM(CASE WHEN condición THEN 1 ELSE 0 END). Las tres clases deben sumar COUNT(*).

## E15
Calcula por marca el GGR de Casino y de todos los demás grupos, en columnas separadas para 2022.

**Pista:** SUM(CASE WHEN productgroup=... THEN stl_ggr_gbp ELSE 0 END).

## E16
Cuenta por marca las cuentas con al menos una apuesta durante 2022, aunque tengan varias filas.

**Pista:** COUNT(DISTINCT CASE WHEN ... THEN accountid END); ELSE NULL implícito.

## E17
Por marca calcula el porcentaje de cuenta-días con depósito positivo en 2022.

**Pista:** Usa fact_account_day; numerador SUM(CASE...) y denominador COUNT(*).

## E18
Clasifica la media de GGR diario por marca en tres bandas: negativa, cero y positiva. La clasificación debe ocurrir después de agregar la vista diaria en marca-fecha.

**Pista:** CTE/subconsulta; CASE WHEN AVG(...) o CASE sobre la media calculada.
