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


/*
Python is the Most Demanded Skill: Python is the most universally required tool, appearing in 5 out of the 8 unique job postings. It spans across various companies and salary tiers (from $111k to $166k).

Spark and GitHub Command the Highest Salaries: The top three highest-paying roles in the dataset (all at Bosch Group, offering $199,675 to $200,000) specifically require Apache Spark. Two of these top three roles also require GitHub, highlighting the premium value of Big Data processing and version control over traditional analyst tools.

Complex Tech Stacks in the Mid-Tier ($165k - $166k): Roles paying around $166k (at companies like PPRO and Volt.io) demand a much wider variety of tools. For example, the PPRO job requires 9 distinct skills (including Python, NoSQL, BigQuery, Redshift, GCP, Kafka, Tableau, Looker, and Terraform), indicating a hybrid role heavily blending Data Engineering and Analytics.

SQL is Paired with Cloud and BI: SQL appears twice, both times alongside Python and Visualization tools (Tableau/Power BI) or Cloud platforms (GCP). This represents the classic, full-stack business intelligence profile.

Visualization Preferences: Tableau is slightly more prevalent (2 mentions) than Power BI (1 mention) or Looker (1 mention) among these high-paying European/German roles.

[
  {
    "job_id": 1202839,
    "job_title_short": "Data Analyst",
    "company_name": "Bosch Group",
    "job_country": "Germany",
    "salary_year_avg": "200000.0",
    "skill_name": "spark"
  },
  {
    "job_id": 1202839,
    "job_title_short": "Data Analyst",
    "company_name": "Bosch Group",
    "job_country": "Germany",
    "salary_year_avg": "200000.0",
    "skill_name": "github"
  },
  {
    "job_id": 107183,
    "job_title_short": "Data Analyst",
    "company_name": "Bosch Group",
    "job_country": "Germany",
    "salary_year_avg": "200000.0",
    "skill_name": "spark"
  },
  {
    "job_id": 156108,
    "job_title_short": "Data Analyst",
    "company_name": "Bosch Group",
    "job_country": "Germany",
    "salary_year_avg": "199675.0",
    "skill_name": "spark"
  },
  {
    "job_id": 156108,
    "job_title_short": "Data Analyst",
    "company_name": "Bosch Group",
    "job_country": "Germany",
    "salary_year_avg": "199675.0",
    "skill_name": "github"
  },
  {
    "job_id": 59701,
    "job_title_short": "Data Analyst",
    "company_name": "Volt.io",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "sql"
  },
  {
    "job_id": 59701,
    "job_title_short": "Data Analyst",
    "company_name": "Volt.io",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "python"
  },
  {
    "job_id": 59701,
    "job_title_short": "Data Analyst",
    "company_name": "Volt.io",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "tableau"
  },
  {
    "job_id": 59701,
    "job_title_short": "Data Analyst",
    "company_name": "Volt.io",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "power bi"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "python"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "nosql"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "bigquery"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "redshift"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "gcp"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "kafka"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "tableau"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "looker"
  },
  {
    "job_id": 20461,
    "job_title_short": "Data Analyst",
    "company_name": "PPRO",
    "job_country": "Germany",
    "salary_year_avg": "166419.5",
    "skill_name": "terraform"
  },
  {
    "job_id": 931367,
    "job_title_short": "Data Analyst",
    "company_name": "Datalogue GmbH",
    "job_country": "Germany",
    "salary_year_avg": "165000.0",
    "skill_name": "sql"
  },
  {
    "job_id": 931367,
    "job_title_short": "Data Analyst",
    "company_name": "Datalogue GmbH",
    "job_country": "Germany",
    "salary_year_avg": "165000.0",
    "skill_name": "python"
  },
  {
    "job_id": 931367,
    "job_title_short": "Data Analyst",
    "company_name": "Datalogue GmbH",
    "job_country": "Germany",
    "salary_year_avg": "165000.0",
    "skill_name": "gcp"
  },
  {
    "job_id": 537995,
    "job_title_short": "Data Analyst",
    "company_name": "Flink",
    "job_country": "Germany",
    "salary_year_avg": "111202.0",
    "skill_name": "python"
  },
  {
    "job_id": 537995,
    "job_title_short": "Data Analyst",
    "company_name": "Flink",
    "job_country": "Germany",
    "salary_year_avg": "111202.0",
    "skill_name": "r"
  },
  {
    "job_id": 1314636,
    "job_title_short": "Data Analyst",
    "company_name": "Lilium",
    "job_country": "Germany",
    "salary_year_avg": "111175.0",
    "skill_name": "python"
  },
  {
    "job_id": 1314636,
    "job_title_short": "Data Analyst",
    "company_name": "Lilium",
    "job_country": "Germany",
    "salary_year_avg": "111175.0",
    "skill_name": "pyspark"
  },
  {
    "job_id": 1314636,
    "job_title_short": "Data Analyst",
    "company_name": "Lilium",
    "job_country": "Germany",
    "salary_year_avg": "111175.0",
    "skill_name": "terminal"
  }
] 
*/