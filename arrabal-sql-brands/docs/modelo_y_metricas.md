# Granularidad y métricas
La tabla activity conserva una fila de resumen de actividad por cuenta, marca, fecha y atributos de actividad/tier. No es una transacción ni una cuenta-día: 545488 filas frente a 248001 combinaciones marca-cuenta-fecha. La combinación (brandid,accountid,summary_date,category,activity_channel,secondary_product,bet_type,productgroup,account_tier,ordinalposition) es única en este extracto; no se garantiza que sea una clave contractual en producción.

Modelo lógico:
- dim_brand: una fila por brandid (2).
- dim_account: una fila por (brandid, accountid) (2000). Fecha de registro y primer depósito son constantes por clave en este extracto. El tier cambia, así que permanece en los hechos.
- fact_account_day: una fila por (brandid,accountid,summary_date) (248001), suma las métricas y registra el número de filas fuente.

Las dos vistas de dimensión se relacionan 1:N con la vista diaria. No unir activity consigo misma por cuenta sin preagregar: puede multiplicar filas. Las vistas se recalculan a partir de activity.

| Indicador | Fórmula en el extracto | Precaución |
|---|---|---|
| Cuentas observadas | COUNT(DISTINCT accountid) dentro de marca | No es la población completa |
| Cuentas con apuesta | COUNT(DISTINCT CASE WHEN plc_betcount>0 THEN accountid END) | Diferente de presencia en la tabla |
| Apuestas realizadas | SUM(plc_betcount) | No es número de filas |
| Importe apostado | SUM(plc_turnover_gbp) | GBP, no mezclar moneda local |
| GGR | SUM(stl_ggr_gbp) | Puede ser negativo, según resultados liquidados |
| NGR | SUM(stl_ggr_gbp) - SUM(bonus_costs) | Definición facilitada; no equivale a beneficio contable |
| Flujo neto | SUM(deposit_gbp)-SUM(withdrawal_gbp) | No equivale al ingreso |
| Importe medio por apuesta | SUM(plc_turnover_gbp)/NULLIF(SUM(plc_betcount),0) | Ratio de sumas |
| % cuenta-días con depósito | 100 × cuenta-días con depósito positivo / cuenta-días observados | No usar filas crudas como denominador |

NA es una categoría literal, no NULL. Los costes de bonos aparecen en NA/Overall y los depósitos en NA; excluirlos puede recortar las métricas globales. No atribuyas esos costes a productos sin una regla de asignación validada.
Para comparar marcas, usa solo 2022: Heart Bingo empieza a mitad de 2021. INICIO/FIN de actividad no implica que la marca se fundara ese día.
