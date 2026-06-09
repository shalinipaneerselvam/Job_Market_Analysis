-- Analyzes job market distribution by country based on total job postings.

SELECT job_country,
       COUNT(*) AS total_jobs
FROM data_jobs
GROUP BY job_country
ORDER BY total_jobs DESC;