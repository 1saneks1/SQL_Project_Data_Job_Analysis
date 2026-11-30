SELECT 
    skills as skill_name,
    ROUND (AVG(salary_year_avg)) AS salary_avg
FROM skills_job_dim
INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND
    job_country = 'Germany'AND
    salary_year_avg IS NOT NULL
GROUP BY skill_name
ORDER BY salary_avg DESC
LIMIT 25

