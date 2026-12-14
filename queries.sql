-- Q1. Previous day's sales (LAG)
SELECT region, sale_date, amount,
       LAG(amount) OVER (PARTITION BY region ORDER BY sale_date) AS prev_amount
FROM sales ORDER BY region, sale_date;

-- Q2. Next day's sales (LEAD)
SELECT region, sale_date, amount,
       LEAD(amount) OVER (PARTITION BY region ORDER BY sale_date) AS next_amount
FROM sales ORDER BY region, sale_date;

-- Q3. Day-on-day change
SELECT region, sale_date, amount,
       amount - LAG(amount) OVER (PARTITION BY region ORDER BY sale_date) AS change
FROM sales ORDER BY region, sale_date;

-- Q4. Running total per region
SELECT region, sale_date, amount,
       SUM(amount) OVER (PARTITION BY region ORDER BY sale_date) AS running_total
FROM sales ORDER BY region, sale_date;

-- Q5. 7-day moving average (first 6 days average the days available)
SELECT region, sale_date, amount,
       ROUND(AVG(amount) OVER (PARTITION BY region ORDER BY sale_date
             ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS avg_7d
FROM sales ORDER BY region, sale_date;

-- Q6. Month-to-date total
SELECT region, sale_date, amount,
       SUM(amount) OVER (PARTITION BY region, strftime('%Y-%m', sale_date)
                         ORDER BY sale_date) AS mtd_total
FROM sales ORDER BY region, sale_date;

-- Q7. Month-on-month growth percentage
WITH m AS (
  SELECT region, strftime('%Y-%m', sale_date) AS month, SUM(amount) AS total
  FROM sales GROUP BY region, month)
SELECT region, month, total,
       ROUND(100.0 * (total - LAG(total) OVER w) / LAG(total) OVER w, 2) AS growth_pct
FROM m WINDOW w AS (PARTITION BY region ORDER BY month)
ORDER BY region, month;

-- Q8. Top 3 sales days per region (RANK keeps ties)
WITH r AS (
  SELECT region, sale_date, amount,
         RANK() OVER (PARTITION BY region ORDER BY amount DESC) AS rnk
  FROM sales)
SELECT * FROM r WHERE rnk <= 3 ORDER BY region, rnk;

-- Q9. Each day's share of its region total
SELECT region, sale_date, amount,
       ROUND(100.0 * amount / SUM(amount) OVER (PARTITION BY region), 2) AS share_pct
FROM sales ORDER BY region, sale_date;

-- Q10. Days that beat the previous day
WITH p AS (
  SELECT region, sale_date, amount,
         LAG(amount) OVER (PARTITION BY region ORDER BY sale_date) AS prev_amount
  FROM sales)
SELECT * FROM p WHERE amount > prev_amount ORDER BY region, sale_date;
