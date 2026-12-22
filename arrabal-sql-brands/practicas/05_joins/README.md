# JOINs y relaciones

Resuelve los ejercicios en el archivo SQL asociado. Ejecuta cada consulta por separado (Ctrl+Enter en DBeaver). Antes de consultar la pista, intenta descomponer el problema. Explica el significado del resultado, no solo el SQL.

## E25
Enriquece filas diarias con nombre de marca y cuenta los registros de cada marca en 2022.

**Pista:** INNER JOIN dim_brand por brandid.

## E26
Cuenta por marca los registros de actividad diaria cuyo accountid no tiene dimensión de cuenta.

**Pista:** LEFT JOIN usando ambas claves; WHERE d.accountid IS NULL; conserva ceros agrupando con FILTER.

## E27
Une las cuentas con actividad en 2021 y 2022 mediante FULL OUTER JOIN. Cuenta por marca solo 2021, ambos años y solo 2022.

**Pista:** CTE con DISTINCT por marca-cuenta para cada año; CASE condicional.

## E28
Demuestra que JOIN fact_account_day con dim_account no multiplica filas. Compara COUNT antes y después.

**Pista:** Usa clave compuesta (brandid,accountid).

## E29
Calcula cuántas cuentas se registraron en 2022 por marca y el porcentaje que tiene una apuesta observada ese año. Conserva cuentas sin apuesta.

**Pista:** LEFT JOIN de dimensión a un conjunto DISTINCT de cuentas que apuestan; numerador COUNT del lado derecho.

## E30
Muestra por marca el promedio de días desde el registro al primer depósito, solo entre cuentas de la muestra cuyo registro ocurrió en 2022.

**Pista:** dim_account; DATE_DIFF; no contar actividad repetida. No es tasa de conversión de todo el negocio.
