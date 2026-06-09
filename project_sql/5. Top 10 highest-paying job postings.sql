-- Analyzes the highest-paying job opportunities available in the job market.

SELECT job_title_short,
       job_title,
       job_country,
       job_location,
       salary_year_avg
FROM data_jobs
WHERE salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10;