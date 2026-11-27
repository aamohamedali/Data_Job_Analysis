WITH top_demand_skills AS 
(
SELECT
    skills_dim.skill_id,
    count(*) AS skill_count
FROM
    job_postings_fact 
    INNER JOIN skills_job_dim ON  job_postings_fact.job_id=skills_job_dim.job_id
    INNER JOIN   skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id

WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_location = 'Anywhere'

GROUP BY
    skills_dim.skill_id
)
, skills_average_salary AS 
(
SELECT
   skills_dim.skills,
   skills_dim.skill_id,
    Round(AVG(salary_year_avg), 0 )AS avg_salary
FROM
    job_postings_fact 
    INNER JOIN skills_job_dim ON  job_postings_fact.job_id=skills_job_dim.job_id
    INNER JOIN   skills_dim ON skills_job_dim.skill_id=skills_dim.skill_id

WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY
    skills_dim.skill_id
)

SELECT
    sas.skills,
    tds.skill_id,
    tds.skill_count,
    sas.avg_salary
FROM
    top_demand_skills tds
    INNER JOIN skills_average_salary sas ON tds.skill_id = sas.skill_id
WHERE
    tds.skill_count > 10
ORDER BY
sas.avg_salary DESC,
    tds.skill_count DESC
    
LIMIT 25;