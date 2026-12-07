   -- Average daily sales INCLUDING closed days (misleading)
   SELECT ROUND(AVG(sales)) AS avg_daily_sales
   FROM sales;

   -- Average daily sales on OPEN days only (correct)
   SELECT ROUND(AVG(sales)) AS avg_daily_sales
   FROM sales
   WHERE open = 1;