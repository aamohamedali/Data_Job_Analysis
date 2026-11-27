/* What are the top paying data analyst jobs? */
WITH top_pay_jobs As 
(
SELECT 
    job_id,
    job_title,
    job_schedule_type,
    salary_year_avg,
    company_dim.name AS company_name
FROM
    job_postings_fact
LEFT JOIN
    company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    salary_year_avg IS NOT NULL AND job_title_short = 'Data Analyst' AND job_work_from_home = TRUE
ORDER BY
    salary_year_avg DESC
LIMIT 10
)

SELECT
top_pay_jobs.*,
skills
FROM
    top_pay_jobs 
    INNER JOIN skills_job_dim
    ON  top_pay_jobs.job_id=skills_job_dim.job_id
    INNER JOIN   skills_dim
    ON skills_job_dim.skill_id=skills_dim.skill_id
ORDER BY
    salary_year_avg DESC
LIMIT 10