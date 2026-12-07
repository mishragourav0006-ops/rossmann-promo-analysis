-- =====================================================
-- Rossmann Store Sales: Promotion effect by store type
-- =====================================================

-- 1. Preview: sales joined with store details
SELECT s.store, s.date, s.sales, s.promo, st.store_type, st.assortment
FROM sales AS s
JOIN store AS st ON s.store = st.store
LIMIT 10;

-- 2. Promo lift by store type (open days, Mon-Fri)
--    Finding: d +42%, c +40%, a +38%, b only +20%
--    Caution: type b has only 17 stores, so treat as an observation, not a conclusion
SELECT st.store_type,
       COUNT(DISTINCT s.store)                          AS num_stores,
       ROUND(AVG(CASE WHEN s.promo = 1 THEN s.sales END)) AS avg_promo,
       ROUND(AVG(CASE WHEN s.promo = 0 THEN s.sales END)) AS avg_no_promo,
       ROUND(100.0 * (AVG(CASE WHEN s.promo = 1 THEN s.sales END)
                    / AVG(CASE WHEN s.promo = 0 THEN s.sales END) - 1), 1) AS promo_lift_pct
FROM sales AS s
JOIN store AS st ON s.store = st.store
WHERE s.open = 1
  AND s.day_of_week BETWEEN 1 AND 5
GROUP BY st.store_type
ORDER BY promo_lift_pct DESC;