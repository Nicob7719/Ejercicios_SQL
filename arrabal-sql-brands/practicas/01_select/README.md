# Exploración y filtros

Resuelve los ejercicios en el archivo SQL asociado. Ejecuta cada consulta por separado (Ctrl+Enter en DBeaver). Antes de consultar la pista, intenta descomponer el problema. Explica el significado del resultado, no solo el SQL.

## E01
Muestra 20 filas de 2022, seleccionando marca, cuenta, fecha, producto y apuestas realizadas. Ordena por fecha, marca, cuenta y categorías para reproducibilidad.

**Pista:** SELECT; WHERE con intervalo semiabierto; ORDER BY; LIMIT.

## E02
Lista las marcas y sus identificadores sin repetir pares.

**Pista:** DISTINCT.

## E03
Lista categorías y grupos de producto distintos de Heart Bingo. Conserva NA y Overall.

**Pista:** Filtra por brandid = 300.

## E04
Cuenta las filas y cuentas distintas en cada marca durante 2022.

**Pista:** COUNT(*) frente a COUNT(DISTINCT accountid).

## E05
Cuenta los registros donde el ingreso bruto liquidado es negativo, por marca.

**Pista:** GGR negativo no es error automáticamente.

## E06
Obtén fechas mínima y máxima de actividad por marca.

**Pista:** MIN/MAX; interpreta cobertura.
