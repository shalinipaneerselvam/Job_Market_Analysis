-- Tracks hiring trends over time by measuring month-over-month growth in job postings.

WITH monthly_counts AS (
    SELECT DATE_TRUNC('month', job_posted_date) AS month,
           COUNT(*) AS total_jobs
    FROM data_jobs
    GROUP BY DATE_TRUNC('month', job_posted_date)
)
SELECT month,
       total_jobs,
       LAG(total_jobs) OVER (ORDER BY month) AS prev_month_jobs,
       total_jobs - LAG(total_jobs) OVER (ORDER BY month) AS mom_change,
       ROUND(
           100.0 * (total_jobs - LAG(total_jobs) OVER (ORDER BY month))
           / NULLIF(LAG(total_jobs) OVER (ORDER BY month), 0),
       2) AS mom_growth_pct
FROM monthly_counts
ORDER BY month;