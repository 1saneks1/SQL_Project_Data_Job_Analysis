# Introduction
📊 Dive into the data job market! Focusing on Data Analyst roles from Germany, this project explores 💰 top-paying jobs, 🔥 in-demand skills, and 📈 where high demand meets high salary. 

🔍 SQL queries? Check them out here: [project_sql folder](/project_sql/)
# Background
Driven by a quest to navigate the data analyst job market more effectively, this project was born from a desire to pinpoint top-paid and in-demand skills, streamlining others work to find optimal jobs.  

Data hails from Luke Barousse [SQL course](https://lukebarousse.com/sql). It's packed with insights on job titles, salaries, locations, and essential skills.
### The questions I wanted to answer through my SQL queries were: 
1. What are top-paying data analyst jobs in Germany?
2. What skills are required for these top-paying jobs?
3. What skills are most in demand for data analysts in Germany?
4. Which skills are associated with higher salaries?
5. What are the most optimal skills to learn?
# Tools I Used
For my deep dive into the data analyst job market, I harnessed the power of several key tools: 

- **SQL :** The backbone of my analysis, allowing me to query the database and unearth critical insights.
- **PostgreSQL :** The chosen database management system, ideal for handling the job posting data.
- **Visual Studio Code :** My go-to for database management and executing SQL queries.
- **Git & GitHub :** Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.
# The Analysis
Each query for this project is aimed at investigating specific aspects of the data analyst job market in Germany. Here's how I approached each question: 
### 1. Top Paying Data Analysts Jobs 
To identify highest-paying roles, I filtered data analyst positions by avarage yearly salary and country, focusing on Germany. This query highlights the high paying opportunities in the field.
 
```sql
SELECT 
    job_id,
    job_title_short,
    name AS company_name,
    job_country,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short = 'Data Analyst' AND
    job_country = 'Germany' AND
    salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10
```
Here's the breakdown of the top data analyst jobs in 2023 in Germany: 
- **Wide Salary Range :** Top 10 paying roles span from $111,175 to $200,000. Salaries split into two groups: seven roles at $165,000-$200,000 and three around $111,000.
- **Company Leader :** Bosch Group holds 4 of the top 10 positions (40%), including the top three spots. However there's a noticeable gap between Bosch's salaries. The company also offers the role with the lowest salary in the top 10 : $111,175.
- **Mostly Full-Time Roles :** 9 of the top 10 paying jobs are full-time. The only exception is the Fraunhofer-Gesellschaft role, which offers both full-time and part-time options and has the fourth highest salary at $179,500.

![Top Paying Roles](project_sql/assets/top_paying_jobs.png) 

*Bar graph visualizing the salary for the top 10 salaries for data analysts in Germany; Generated this graph in Excel from my SQL queries*

### 2. Skills for Top Paying Jobs
To understand what skills are required for the top-paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high-compensation roles.
```sql
WITH top_paying_jobs AS (
    SELECT 
    job_id,
    job_title_short,
    name AS company_name,
    job_country,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short = 'Data Analyst' AND
    job_country = 'Germany' AND
    salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10
)

SELECT
top_paying_jobs.job_id,
job_title_short,
company_name,
job_country,
salary_year_avg,
skills AS skill_name
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
LIMIT 10
```
Here's the breakdown of the most demanded skills for the top 10 highest paying data analyst jobs in Germany in 2023 (While the top-paying jobs query identifies 10 roles, skill counts are derived from the 9 roles, as 1 posting has no associated skills in the dataset) :

- **Python** is leading, mentioned in 5 of the top 10 job postings (50%).
- **Tableau**, **SQL** and **Spark** follow with 3 mentions each.
- **R**, **Looker**, **GCP**, and **GitHub** appear in 2 postings each, while **NoSQL** and **Power BI** are mentioned only once.

![Top Skills in Top Paying Roles](project_sql/assets/top%20skills%20in%20top%20paying%20jobs.png) 

*Bar graph visualizing the count of skills for the top 10 paying jobs for data analysts; Generated this graph in Excel from my SQL queries*

### 3. In-Demand Skills for Data Analysts
This query helped identify the skills most frequently requested in job postings, directing focus to areas with high demand.

```sql
SELECT 
    skills AS skill_name,
    COUNT(skills_job_dim.job_id) AS skill_count
FROM 
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst' AND
    job_country = 'Germany'
GROUP BY 
    skill_name
ORDER BY 
    skill_count DESC
LIMIT 5
```
Here's the breakdown of the most demanded skillls for data analysts in Germany in 2023:

- **SQL** is the most requested skill, appearing in 2,947 job postings.
- **Python** is second with 2,316 postings, about 27% fewer than SQL.
- **Tableau**, **Excel**, and **Power BI** are close to each other with 1,370, 1,327, and 1,303 postings, each roughly half of SQL's demand.

![Most In-Demand Skills](project_sql/assets/top%20demanded%20skills.png)

*Bar graph showing the 5 most requested skills across all data analyst job postings in Germany; generated in Excel from my SQL queries*

### 4. Skills Based on Salary

Explories the average salaries associated with different skills revealed which skills are the highest paying.

```sql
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
```
Here's the breakdown of the results for top paying skills for Data Analysts in Germany:

- **Cloud and data engineering tools lead the ranking.** Kafka, Terraform, BigQuery, NoSQL, and Redshift are tied at the top with an average salary of $166,420.
- **Python and its libraries sit lower in the ranking.** Pandas ($108,413), Matplotlib ($107,492), NumPy ($105,650), and Python itself ($104,243) are all near the bottom.
- **Power BI is the lowest-paying skill at $97,749**, about 41% less than the top group.
- The gap between the highest and lowest average salary is large: the top skills pay roughly 70% more than Power BI.

![Top Skill by Salary](project_sql/assets/top%20skills%20by%20salary.png)

*Table of the average salary for top 25 paying skills for data analysts. From Excel.*

### 5. Most Optimal Skills to Learn

Combining results from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.

```sql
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
    salary_avg,
    demand_count
LIMIT 10
```

![Optimal Skills](project_sql/assets/optimal%20skills%20pic.png) 

*Table of the most optimal skills for Data Analysts in Germany in 2023*

Here's a breakdown of the most optimal skills for Data Analysts:
- **Spark** has the highest average salary at $138,261, but it is mentioned in only 7 postings.
- **Python** offers the best balance: it is the second most in-demand skill (18 postings) and has the second highest average salary ($104,243).
- **SQL** is the most in-demand skill (24 postings), but its average salary of $93,688 is below Python ($104,243) and Tableau ($97,211)
- **Tableau** is in the middle on both measures, with 13 postings and $97,211.
- **Excel and R** have the lowest demand (7 postings each) and the lowest salaries, at $87,623 and $81,862.

High demand **does not** guarantee a high salary: the most in-demand skill (SQL) ranks only fourth by pay, while the best-paid skill (Spark) has the fewest postings.

# What I Learned

Throughout this adventure, I've turbocharted  my SQL toolkit with some serious firepower:

- **🧩Complex Query Crafting :** Mastered the art of advanced SQL, merging tables like a pro wielding WITH clauses for ninja-level temp table maneuvers.
- **📊Data Aggregation :** Got cozy with GROUP BY and turned aggregate functions like COUNT() and AVG() into my data-summarizing sidekicks.
- **💡Analytical Wizardry:** Leveled up my real-world puzzle-solving skills, turning questions into actionable, insightful SQL queries.

# Conclusions

### Insights
From the analysis, several general insights emerged: 

1.  **Top-Paying Data Analysts Jobs :** The highest-paying jobs for Data Analysts in Germany offer a wide range of salaries, the highest at $200,000.
2. **Skills for Top-Paying Jobs :** High-paying data analyst jobs in Germany require advanced proficiency in Python, suggesting it's a critical skill for earning a top salary.
3. **Most In-Demand Skills :** SQL is the most demanded skill in the data analyst job market, thus making it essential for job seekers.
4. **Skills with Higher Salaries :** Specialized skills, such as Cloud and Data Engineering tools lead the ranking: **Kafka**, **Terraform**, **BigQuery**, **NoSQL**, and **Redshift** are tied at the top with an average salary of $166,420.
5. **Optimal Skills for Job Market Value :** **Python** is the second the most demanded skill after **SQL** (18 VS 24). However, **Python** offers higher salary than **SQL** ($104,243 VS $93,688). So **Python** is the most optimal skill in Germany.

### Closing thoughts

This project enhanced my SQL skills and provided valuable insights into the data analyst job market. The findings from the analysis serve as a guide to prioritizing skill development and job search efforts. Aspiring data analysts can better position themselves in a competitive job market by focusing on high-demand, high-salary skills. This exploration highlights the importance of continuous learning and adaptation to emerging trends in the field of data analytics.