-- Analyzes job demand by ranking job titles based on total job postings.

SELECT job_title_short,
       COUNT(*) AS total_postings
FROM data_jobs
GROUP BY job_title_short
ORDER BY total_postings DESC
LIMIT 10;