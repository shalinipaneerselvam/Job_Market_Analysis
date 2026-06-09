-- Analyzes long-term hiring trends by tracking the cumulative growth of job postings over time.

SELECT DATE_TRUNC('month', job_posted_date) AS month,
       COUNT(*) AS monthly_jobs,
       SUM(COUNT(*)) OVER (ORDER BY DATE_TRUNC('month', job_posted_date)) AS running_total,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_total
FROM data_jobs
GROUP BY DATE_TRUNC('month', job_posted_date)
ORDER BY month;
 