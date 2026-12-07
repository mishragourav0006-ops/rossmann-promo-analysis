-- =====================================================
-- Rossmann Store Sales: Promotion Analysis
-- Question: Do promotions actually increase sales, and how?
-- All queries use open days only (closed days have €0 sales)
-- =====================================================


-- 1. Overall: average sales on promo vs non-promo days
--    Result: promo days +39%, but misleading because promos only run Mon-Fri
SELECT promo,
       COUNT(*)          AS num_days,
       ROUND(AVG(sales)) AS avg_daily_sales
FROM sales
WHERE open = 1
GROUP BY promo;


-- 2. Sales by weekday and promo
--    Finding: promos never run on weekends; very few stores open on Sundays
SELECT day_of_week,
       promo,
       COUNT(*)          AS num_days,
       ROUND(AVG(sales)) AS avg_daily_sales
FROM sales
WHERE open = 1
GROUP BY day_of_week, promo
ORDER BY day_of_week, promo;


-- 3. Fair comparison: promo lift per weekday (Mon-Fri)
--    Finding: lift falls from +57% on Monday to +22% on Friday
SELECT day_of_week,
       ROUND(AVG(CASE WHEN promo = 1 THEN sales END)) AS avg_promo,
       ROUND(AVG(CASE WHEN promo = 0 THEN sales END)) AS avg_no_promo,
       ROUND(100.0 * (AVG(CASE WHEN promo = 1 THEN sales END)
                    / AVG(CASE WHEN promo = 0 THEN sales END) - 1), 1) AS promo_lift_pct
FROM sales
WHERE open = 1
  AND day_of_week BETWEEN 1 AND 5
GROUP BY day_of_week
ORDER BY day_of_week;


-- 4. Promo effect split into customers vs spend per customer (Mon-Fri)
--    Finding: +20% customers and +16% spend per customer = ~+39% sales
SELECT promo,
       ROUND(AVG(customers))                        AS avg_customers,
       ROUND(1.0 * SUM(sales) / SUM(customers), 2)  AS avg_spend_per_customer
FROM sales
WHERE open = 1
  AND day_of_week BETWEEN 1 AND 5
GROUP BY promo;