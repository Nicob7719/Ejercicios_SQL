# Diccionario de datos observado

51 columnas. Tipos detectados directamente por DuckDB; descripciones basadas en el diccionario del titular o, cuando se indica, en el nombre del campo. Los campos DECIMAL conservan su escala.

| Campo | Tipo DuckDB | Significado |
|---|---|---|
| accountid | BIGINT | Identificador de cuenta |
| registration_date | DATE | Fecha de registro |
| brandid | BIGINT | Identificador de marca |
| agp_brand | VARCHAR | Nombre de marca |
| reporting_region | VARCHAR | Región de reporting |
| market | VARCHAR | Mercado (campo del extracto) |
| reg_channel | VARCHAR | Canal de registro |
| firstdeposit_createddate | DATE | Fecha de primer depósito |
| reg_prod | VARCHAR | Producto inicial de registro |
| foundation_category | VARCHAR | Categoría de origen (semántica exacta no documentada) |
| account_tier | VARCHAR | Nivel de cuenta observado (varía) |
| ordinalposition | BIGINT | Posición ordinal del nivel (menor = superior según diccionario) |
| summary_date | DATE | Fecha de la actividad |
| category | VARCHAR | Categoría de actividad |
| activity_channel | VARCHAR | Canal/dispositivo de actividad |
| secondary_product | VARCHAR | Producto secundario |
| bet_type | VARCHAR | Tipo de apuesta |
| productgroup | VARCHAR | Grupo de producto |
| plc_turnover_gbp | DECIMAL(15,9) | Importe apostado realizado en GBP |
| plc_turnover | DECIMAL(15,9) | Importe apostado realizado en moneda local |
| plc_turnover_gbp_rcash | DECIMAL(15,9) | Importe apostado realizado en GBP de dinero real |
| plc_turnover_rcash | DECIMAL(15,9) | Importe apostado realizado en moneda local de dinero real |
| plc_turnover_gbp_bonus | DECIMAL(13,9) | Importe apostado realizado en GBP de bonos |
| plc_turnover_bonus | DECIMAL(13,9) | Importe apostado realizado en moneda local de bonos |
| plc_betcount | DECIMAL(14,9) | Recuento de apuestas realizadas |
| stl_turnover_gbp | DECIMAL(15,9) | Importe apostado liquidado en GBP |
| stl_turnover | DECIMAL(15,9) | Importe apostado liquidado en moneda local |
| stl_turnover_gbp_rcash | DECIMAL(15,9) | Importe apostado liquidado en GBP de dinero real |
| stl_turnover_rcash | DECIMAL(15,9) | Importe apostado liquidado en moneda local de dinero real |
| stl_turnover_gbp_bonus | DECIMAL(13,9) | Importe apostado liquidado en GBP de bonos |
| stl_turnover_bonus | DECIMAL(13,9) | Importe apostado liquidado en moneda local de bonos |
| stl_ggr_gbp | DECIMAL(14,9) | Ingreso bruto de juego liquidado (GGR) en GBP |
| stl_ggr | DECIMAL(14,9) | Ingreso bruto de juego liquidado (GGR) en moneda local |
| stl_ggr_gbp_rcash | DECIMAL(14,9) | Ingreso bruto de juego liquidado (GGR) en GBP de dinero real |
| stl_ggr_rcash | DECIMAL(14,9) | Ingreso bruto de juego liquidado (GGR) en moneda local de dinero real |
| stl_ggr_gbp_bonus | DECIMAL(12,9) | Ingreso bruto de juego liquidado (GGR) en GBP de bonos |
| stl_ggr_bonus | DECIMAL(12,9) | Ingreso bruto de juego liquidado (GGR) en moneda local de bonos |
| stl_betting_duty | DECIMAL(9,9) | Campo de coste/tasa del extracto; definición exacta no documentada. |
| stl_licence_fee | DECIMAL(9,9) | Campo de coste/tasa del extracto; definición exacta no documentada. |
| stl_tax | DECIMAL(9,9) | Campo de coste/tasa del extracto; definición exacta no documentada. |
| stl_partnerfee | DECIMAL(9,9) | Campo de coste/tasa del extracto; definición exacta no documentada. |
| stl_betcount | DECIMAL(14,9) | Recuento de apuestas liquidadas (interpretación por nombre) |
| deposit | DECIMAL(14,9) | Depósitos (moneda local) |
| deposit_gbp | DECIMAL(14,9) | Depósitos (GBP) |
| withdrawal | DECIMAL(14,9) | Retiradas (moneda local) |
| withdrawal_gbp | DECIMAL(14,9) | Retiradas (GBP) |
| bonus_costs | DECIMAL(13,9) | Coste total de bonos (empleado en definición del NGR) |
| realcash_costs | DECIMAL(13,9) | Coste de efectivo (interpretación por nombre) |
| bonusfunds_costs | DECIMAL(12,9) | Coste de fondos bonus (interpretación por nombre) |
| bonus_costs_accurrency | DECIMAL(13,9) | Coste de bonos en moneda de cuenta (interpretación por nombre) |
| bonusfunds_costs_accurrency | DECIMAL(12,9) | Coste de fondos bonus en moneda de cuenta (interpretación por nombre) |
