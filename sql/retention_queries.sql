-- Customer retention analysis (synthetic sample data)
SELECT COUNT(*) AS customers, SUM(churned) AS churned,
 ROUND(100.0*SUM(churned)/COUNT(*),2) AS churn_rate_pct,
 ROUND(100.0*(1.0*COUNT(*)-SUM(churned))/COUNT(*),2) AS retention_rate_pct
FROM customers;

SELECT plan, COUNT(*) AS customers, SUM(churned) AS churned,
 ROUND(100.0*SUM(churned)/COUNT(*),2) AS churn_rate_pct
FROM customers GROUP BY plan ORDER BY churn_rate_pct DESC;

SELECT region, COUNT(*) AS customers,
 ROUND(100.0*SUM(churned)/COUNT(*),2) AS churn_rate_pct
FROM customers GROUP BY region ORDER BY churn_rate_pct DESC;

SELECT churned, ROUND(AVG(tenure_months),1) AS avg_tenure,
 ROUND(AVG(usage_score),1) AS avg_usage,
 ROUND(AVG(support_tickets),2) AS avg_support_tickets
FROM customers GROUP BY churned;

SELECT SUM(monthly_fee_ngn) AS retained_monthly_revenue_ngn
FROM customers WHERE churned = 0;
