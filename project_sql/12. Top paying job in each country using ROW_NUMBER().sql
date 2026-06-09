-- Analyzes the best-paying job opportunities across countries by selecting the highest salary in each market.

WITH ranked_jobs AS (
    SELECT job_country,
           job_title_short,
           job_title,
           salary_year_avg,
           ROW_NUMBER() OVER (PARTITION BY job_country ORDER BY salary_year_avg DESC) AS rn
    FROM data_jobs
    WHERE salary_year_avg IS NOT NULL
)
SELECT job_country,
       job_title_short,
       job_title,
       salary_year_avg
FROM ranked_jobs
WHERE rn = 1
ORDER BY salary_year_avg DESC;