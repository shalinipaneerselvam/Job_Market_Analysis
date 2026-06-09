-- Analyzes country-wise salary competitiveness by ranking job markets based on average earnings.

SELECT job_country,
       ROUND(AVG(salary_year_avg)::NUMERIC, 2) AS avg_salary,
       COUNT(*) AS total_jobs,
       DENSE_RANK() OVER (ORDER BY AVG(salary_year_avg) DESC) AS salary_rank
FROM data_jobs
WHERE salary_year_avg IS NOT NULL
GROUP BY job_country
ORDER BY salary_rank;
 