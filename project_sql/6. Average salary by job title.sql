-- Analyzes salary trends across job titles to compare earning potential in the job market.

SELECT job_title_short,
       COUNT(*) AS total_jobs,
       ROUND(AVG(salary_year_avg)::NUMERIC, 2) AS avg_salary,
       MAX(salary_year_avg) AS max_salary,
       MIN(salary_year_avg) AS min_salary
FROM data_jobs
WHERE salary_year_avg IS NOT NULL
GROUP BY job_title_short
ORDER BY avg_salary DESC;