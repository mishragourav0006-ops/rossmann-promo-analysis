-- =====================================================
-- Rossmann Store Sales: Promo2 (long-running promotion programme)
-- Question: Do stores in Promo2 sell more than stores not in it?
-- =====================================================

-- 1. Overlap check: do daily promos also happen in Promo2 stores? (open days)
--    Finding: yes; daily promos run on ~45% of days in BOTH groups,
--    so daily promos don't bias the Promo2 comparison
SELECT st.promo2,
       s.promo,
       COUNT(*) AS num_days
FROM sales AS s
JOIN store AS st ON s.store = st.store
WHERE s.open = 1
GROUP BY st.promo2, s.promo
ORDER BY st.promo2, s.promo;


-- 2. Promo2 vs non-Promo2 stores (open days)
--    Hypothesis: Promo2 stores sell more -> NOT supported
--    Finding: Promo2 stores sell 11% less, with 19% fewer customers but 11% higher spend per customer
--    Caution: correlation, not causation. Stores were not randomly assigned to Promo2
--    (weaker stores may have been chosen), so this does not show whether Promo2 works.
--    A before/after comparison per store would be needed.
SELECT st.promo2,
       COUNT(DISTINCT s.store)                         AS num_stores,
       ROUND(AVG(s.sales))                             AS avg_daily_sales,
       ROUND(AVG(s.customers))                         AS avg_customers,
       ROUND(1.0 * SUM(s.sales) / SUM(s.customers), 2) AS avg_spend_per_customer
FROM sales AS s
JOIN store AS st ON s.store = st.store
WHERE s.open = 1
GROUP BY st.promo2;