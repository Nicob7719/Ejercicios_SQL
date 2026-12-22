-- Ejecutar después de importar: vistas lógicas, no duplican el almacenamiento.
CREATE OR REPLACE VIEW dim_brand AS
SELECT DISTINCT brandid, agp_brand FROM activity;

-- Una fila por clave compuesta (brandid, accountid).
-- registration_date y firstdeposit_createddate son constantes por clave en este extracto.
CREATE OR REPLACE VIEW dim_account AS
SELECT brandid, accountid,
       MIN(registration_date) AS registration_date,
       MIN(firstdeposit_createddate) AS firstdeposit_createddate
FROM activity GROUP BY brandid, accountid;

CREATE OR REPLACE VIEW fact_account_day AS
SELECT brandid, accountid, summary_date,
       COUNT(*) AS source_rows,
       SUM(plc_betcount) AS placed_bets,
       SUM(plc_turnover_gbp) AS placed_stakes_gbp,
       SUM(stl_turnover_gbp) AS settled_stakes_gbp,
       SUM(stl_ggr_gbp) AS ggr_gbp,
       SUM(bonus_costs) AS bonus_gbp,
       SUM(stl_ggr_gbp) - SUM(bonus_costs) AS ngr_gbp,
       SUM(deposit_gbp) AS deposits_gbp,
       SUM(withdrawal_gbp) AS withdrawals_gbp
FROM activity GROUP BY brandid, accountid, summary_date;
