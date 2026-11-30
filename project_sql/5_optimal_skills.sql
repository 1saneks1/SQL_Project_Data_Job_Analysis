WITH top_demanded_skills AS (
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills AS skill_name,
        COUNT(skills_job_dim.job_id) AS skill_count
    FROM 
        job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        job_country = 'Germany' AND
        salary_year_avg IS NOT NULL
    GROUP BY skills_dim.skill_id
), top_paying_skills AS (
    SELECT 
        skills_job_dim.skill_id,
        ROUND (AVG(salary_year_avg)) AS salary_avg
    FROM skills_job_dim
    INNER JOIN job_postings_fact ON skills_job_dim.job_id = job_postings_fact.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        job_country = 'Germany'AND
        salary_year_avg IS NOT NULL
    GROUP BY skills_job_dim.skill_id
)

SELECT 
    top_demanded_skills.skill_id,
    top_demanded_skills.skill_name,
    top_demanded_skills.skill_count,
    top_paying_skills.salary_avg
FROM top_demanded_skills 
INNER  JOIN top_paying_skills ON top_demanded_skills.skill_id = top_paying_skills.skill_id
WHERE skill_count > 5
ORDER BY salary_avg DESC,
    skill_count DESC
LIMIT 25

--rewriting this same query more concisely

SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS salary_avg
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    job_country = 'Germany' AND
    salary_year_avg IS NOT NULL
GROUP BY
    skills_dim.skill_id
HAVING 
    COUNT(skills_job_dim.job_id) > 5
ORDER BY
    salary_avg DESC,
    demand_count
LIMIT 10