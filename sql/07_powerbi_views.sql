CREATE VIEW store_promo_summary AS
SELECT s.store,
       st.store_type,
       st.assortment,
       st.competition_distance,
       st.promo2,
       AVG(CASE WHEN s.promo = 1 THEN s.sales END) AS avg_sales_promo,
       AVG(CASE WHEN s.promo = 0 THEN s.sales END) AS avg_sales_no_promo,
       AVG(CASE WHEN s.promo = 1 THEN s.sales END)
     - AVG(CASE WHEN s.promo = 0 THEN s.sales END) AS extra_eur_per_promo_day,
       100.0 * (AVG(CASE WHEN s.promo = 1 THEN s.sales END)
              / AVG(CASE WHEN s.promo = 0 THEN s.sales END) - 1) AS promo_lift_pct
FROM sales AS s
JOIN store AS st
  ON s.store = st.store
WHERE s.open = 1
  AND s.day_of_week BETWEEN 1 AND 5
GROUP BY s.store, st.store_type, st.assortment, st.competition_distance, st.promo2;

   SELECT * FROM store_promo_summary LIMIT 5;

   CREATE VIEW weekday_promo_summary AS
SELECT day_of_week,
       CASE day_of_week
         WHEN 1 THEN 'Mon'
         WHEN 2 THEN 'Tue'
         WHEN 3 THEN 'Wed'
         WHEN 4 THEN 'Thu'
         WHEN 5 THEN 'Fri'
       END AS day_name,
       AVG(CASE WHEN promo = 1 THEN sales END) AS avg_sales_promo,
       AVG(CASE WHEN promo = 0 THEN sales END) AS avg_sales_no_promo,
       100.0 * (AVG(CASE WHEN promo = 1 THEN sales END)
              / AVG(CASE WHEN promo = 0 THEN sales END) - 1) AS promo_lift_pct
FROM sales
WHERE open = 1
  AND day_of_week BETWEEN 1 AND 5
GROUP BY day_of_week;

SELECT * FROM weekday_promo_summary ORDER BY day_of_week;