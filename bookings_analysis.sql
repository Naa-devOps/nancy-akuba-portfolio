-- Home services bookings analysis (SAMPLE DATA, SQLite syntax)
-- 1. Revenue and jobs by service
SELECT service, COUNT(*) AS jobs, SUM(amount_ghs) AS revenue_ghs
FROM bookings WHERE status='Completed' GROUP BY service ORDER BY revenue_ghs DESC;

-- 2. Cancellation rate by area
SELECT area, ROUND(100.0*SUM(status='Cancelled')/COUNT(*),1) AS cancel_pct
FROM bookings GROUP BY area ORDER BY cancel_pct DESC;

-- 3. Monthly revenue with change from previous month
WITH m AS (SELECT strftime('%Y-%m',booking_date) AS month, SUM(amount_ghs) AS revenue
FROM bookings WHERE status='Completed' GROUP BY month)
SELECT month, revenue, revenue - LAG(revenue) OVER (ORDER BY month) AS change FROM m;

-- 4. Repeat customers
SELECT COUNT(*) AS customers, SUM(n>1) AS repeat_customers
FROM (SELECT customer_id, COUNT(*) AS n FROM bookings WHERE status='Completed' GROUP BY customer_id);
