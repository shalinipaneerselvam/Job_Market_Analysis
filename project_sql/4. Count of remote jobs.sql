-- Analyzes the distribution of remote and onsite jobs in the job market.

SELECT job_work_from_home,
       COUNT(*) AS total_jobs
FROM data_jobs
GROUP BY job_work_from_home
ORDER BY job_work_from_home DESC;