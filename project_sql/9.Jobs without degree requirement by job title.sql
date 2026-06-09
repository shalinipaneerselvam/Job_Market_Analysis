-- Analyzes no-degree job opportunities across job titles to identify accessible career paths.

SELECT job_title_short,
       COUNT(*) AS total_jobs,
       SUM(CASE WHEN job_no_degree_mention = TRUE THEN 1 ELSE 0 END) AS no_degree_jobs,
       ROUND(100.0 * SUM(CASE WHEN job_no_degree_mention = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS no_degree_pct
FROM data_jobs
GROUP BY job_title_short
ORDER BY no_degree_pct DESC;