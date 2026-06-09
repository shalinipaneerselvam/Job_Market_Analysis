-- Analyzes salary competitiveness by ranking job titles based on average earnings.

SELECT job_title_short,
       ROUND(AVG(salary_year_avg)::NUMERIC, 2) AS avg_salary,
       COUNT(*) AS total_jobs,
       RANK() OVER (ORDER BY AVG(salary_year_avg) DESC) AS salary_rank
FROM data_jobs
WHERE salary_year_avg IS NOT NULL
GROUP BY job_title_short
ORDER BY salary_rank;