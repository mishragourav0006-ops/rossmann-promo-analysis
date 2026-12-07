-- =====================================================
-- Rossmann Store Sales: Does competitor distance affect promo response?
-- Hypothesis: promos work better when a competitor is close
-- =====================================================

-- 1. Promo lift by competitor distance group (open days, Mon-Fri)
--    Finding: lift is 36-40% in every group -> hypothesis NOT supported
--    Bonus: stores with a competitor under 500 m have the highest normal sales (likely busy city locations)
--    Note: 'unknown' group has only 3 stores, too few to interpret
SELECT CASE
         WHEN st.competition_distance IS NULL  THEN '5. unknown'
         WHEN st.competition_distance < 500    THEN '1. under 500 m'
         WHEN st.competition_distance < 2000   THEN '2. 500 m - 2 km'
         WHEN st.competition_distance < 10000  THEN '3. 2 - 10 km'
         ELSE '4. over 10 km'
       END AS competitor_distance,
       COUNT(DISTINCT s.store) AS num_stores,
       ROUND(AVG(CASE WHEN s.promo = 1 THEN s.sales END)) AS avg_promo,
       ROUND(AVG(CASE WHEN s.promo = 0 THEN s.sales END)) AS avg_no_promo,
       ROUND(100.0 * (AVG(CASE WHEN s.promo = 1 THEN s.sales END)
                    / AVG(CASE WHEN s.promo = 0 THEN s.sales END) - 1), 1) AS promo_lift_pct
FROM sales AS s
JOIN store AS st ON s.store = st.store
WHERE s.open = 1
  AND s.day_of_week BETWEEN 1 AND 5
GROUP BY competitor_distance
ORDER BY competitor_distance;