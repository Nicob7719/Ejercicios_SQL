# Agregaciones y KPIs

Resuelve los ejercicios en el archivo SQL asociado. Ejecuta cada consulta por separado (Ctrl+Enter en DBeaver). Antes de consultar la pista, intenta descomponer el problema. Explica el significado del resultado, no solo el SQL.

## E07
Por marca en 2022, calcula apuestas realizadas, importe apostado (GBP), GGR, coste de bonos y NGR.

**Pista:** SUM; NGR = GGR - bonus_costs. No filtres NA/Overall.

## E08
Calcula GGR y apuestas por marca y productgroup en 2022. No calcules NGR por producto: puede haber bonos en filas Overall/NA.

**Pista:** Dos dimensiones en GROUP BY.

## E09
Cuenta por marca los días con algún registro y las cuentas con algún registro en 2022.

**Pista:** COUNT DISTINCT por fecha y cuenta; presencia no equivale a apuesta.

## E10
Calcula el importe medio apostado por apuesta realizada en 2022 por marca.

**Pista:** Ratio de sumas, no AVG de ratios; NULLIF protege el denominador.

## E11
Encuentra pares marca-producto con un total de más de 1000 apuestas realizadas en 2022.

**Pista:** HAVING filtra después de agrupar.

## E12
Obtén depósitos, retiradas y flujo neto de caja (GBP) por marca en 2022. Explica por qué el flujo neto no es NGR.

**Pista:** SUM(deposit_gbp) - SUM(withdrawal_gbp).
