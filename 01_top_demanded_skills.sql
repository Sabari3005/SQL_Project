/*
Question: What are the most in-demand skills for data engineers?
- Join job postings to inner join table similar to query 2
- Identify the top 10 in-demand skills for data engineers
- Focus on remote job postings
- Why? Retrieves the top 10 skills with the highest demand in the remote job market,
    providing insights into the most valuable skills for data engineers seeking remote work
*/

SELECT
 sd.skills,
 count(jpf.*)
From Job_postings_fact as jpf
Left join skills_job_dim as sjd 
On sjd.job_id = jpf.job_id 
Left join skills_dim as sd
On sd.skill_id = sjd.skill_id
Where
jpf.job_title_short = 'Data Engineer' 
And 
job_work_from_home = True
Group by sd.skills
Order by count(jpf.*) Desc
Limit 10;


