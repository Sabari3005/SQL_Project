/*
Question: What are the highest-paying skills for data engineers?
- Calculate the median salary for each skill required in data engineer positions
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest compensation while also showing 
    how common those skills are, providing a more complete picture for skill development priorities
*/
SELECT
 sd.Skills,
 median(jpf.salary_year_avg) ,
 count(jpf.*)
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd 
ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim as sd
ON sd.skill_id = sjd.skill_id 
WHERE job_title_short = 'Data Engineer' AND job_work_from_home = 'TRUE'
GROUP BY sd.Skills
HAVING COUNT(sd.Skills) >= 100
ORDER BY median(jpf.salary_year_avg) DESC
LIMIT 25;