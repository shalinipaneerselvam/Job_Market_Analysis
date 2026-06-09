-- Analyzes workforce flexibility trends by comparing remote and onsite job opportunities.

SELECT
    SUM(CASE WHEN job_work_from_home = TRUE THEN 1 ELSE 0 END) AS remote_jobs,
    SUM(CASE WHEN job_work_from_home = FALSE THEN 1 ELSE 0 END) AS onsite_jobs,
    COUNT(*) AS total_jobs,
    ROUND(100.0 * SUM(CASE WHEN job_work_from_home = TRUE THEN 1 ELSE 0 END) / COUNT(*), 2) AS remote_pct,
    ROUND(100.0 * SUM(CASE WHEN job_work_from_home = FALSE THEN 1 ELSE 0 END) / COUNT(*), 2) AS onsite_pct
FROM data_jobs;