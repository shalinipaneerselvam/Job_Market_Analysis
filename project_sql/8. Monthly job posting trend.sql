-- Tracks monthly hiring activity to understand job market growth and recruitment trends.

SELECT DATE_TRUNC('month', job_posted_date) AS posting_month,
       COUNT(*) AS total_jobs,
       SUM(CASE WHEN job_work_from_home = TRUE THEN 1 ELSE 0 END) AS remote_jobs,
       ROUND(100.0 * SUM(CASE WHEN job_work_from_home = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS remote_pct
FROM data_jobs
GROUP BY posting_month
ORDER BY posting_month ASC;