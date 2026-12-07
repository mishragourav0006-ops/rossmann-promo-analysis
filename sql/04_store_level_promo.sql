-- =====================================================
-- Rossmann Store Sales: Promotion effect per individual store
-- Question: Which stores respond best and worst to promotions?
-- All queries: open days, Mon-Fri only
-- =====================================================

-- 1. Top 10 stores by % promo lift
--    Finding: lift ranges +77% to +102%; mostly smaller stores; mixed store types
SELECT s.store,
       st.store_type,
       ROUND(AVG(CASE WHEN s.promo = 1 THEN s.sales END)) AS avg_promo,
       ROUND(AVG(CASE WHEN s.promo = 0 THEN s.sales END)) AS avg_no_promo,
       ROUND(100.0 * (AVG(CASE WHEN s.promo = 1 THEN s.sales END)
                    / AVG(CASE WHEN s.promo = 0 THEN s.sales END) - 1), 1) AS promo_lift_pct
FROM sales AS s
JOIN store AS st ON s.store = st.store
WHERE s.open = 1
  AND s.day_of_week BETWEEN 1 AND 5
GROUP BY s.store, st.store_type
ORDER BY promo_lift_pct DESC
LIMIT 10;


-- 2. Top 10 stores by extra euros per promo day
--    Finding: different stores than the % ranking; big stores gain up to +7,216 EUR per promo day
--    Lesson: the ranking metric changes the answer; euros matter more for the budget
SELECT s.store,
       st.store_type,
       ROUND(AVG(CASE WHEN s.promo = 1 THEN s.sales END)) AS avg_promo,
       ROUND(AVG(CASE WHEN s.promo = 0 THEN s.sales END)) AS avg_no_promo,
       ROUND(AVG(CASE WHEN s.promo = 1 THEN s.sales END)
           - AVG(CASE WHEN s.promo = 0 THEN s.sales END)) AS extra_eur_per_promo_day,
       ROUND(100.0 * (AVG(CASE WHEN s.promo = 1 THEN s.sales END)
                    / AVG(CASE WHEN s.promo = 0 THEN s.sales END) - 1), 1) AS promo_lift_pct
FROM sales AS s
JOIN store AS st ON s.store = st.store
WHERE s.open = 1
  AND s.day_of_week BETWEEN 1 AND 5
GROUP BY s.store, st.store_type
ORDER BY extra_eur_per_promo_day DESC
LIMIT 10;


-- 3. Bottom 10 stores by extra euros per promo day
--    Finding: worst stores gain only 67-710 EUR per promo day (as low as +2%)
--    Type b appears 4 times vs ~0.15 expected by chance (17 of 1,115 stores) -> real pattern
SELECT s.store,
       st.store_type,
       ROUND(AVG(CASE WHEN s.promo = 1 THEN s.sales END)) AS avg_promo,
       ROUND(AVG(CASE WHEN s.promo = 0 THEN s.sales END)) AS avg_no_promo,
       ROUND(AVG(CASE WHEN s.promo = 1 THEN s.sales END)
           - AVG(CASE WHEN s.promo = 0 THEN s.sales END)) AS extra_eur_per_promo_day,
       ROUND(100.0 * (AVG(CASE WHEN s.promo = 1 THEN s.sales END)
                    / AVG(CASE WHEN s.promo = 0 THEN s.sales END) - 1), 1) AS promo_lift_pct
FROM sales AS s
JOIN store AS st ON s.store = st.store
WHERE s.open = 1
  AND s.day_of_week BETWEEN 1 AND 5
GROUP BY s.store, st.store_type
ORDER BY extra_eur_per_promo_day ASC
LIMIT 10;