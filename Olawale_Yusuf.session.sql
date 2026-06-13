create table january_job as
select *
from job_postings
where extract(month from job_posted_date)=1;


CREATE TABLE february_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

CREATE TABLE march_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 3;

CREATE TABLE april_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 4;

CREATE TABLE may_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 5;

CREATE TABLE june_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 6;

CREATE TABLE july_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 7;

CREATE TABLE august_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 8;

CREATE TABLE september_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 9;

CREATE TABLE october_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 10;

CREATE TABLE november_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 11;

CREATE TABLE december_job AS
SELECT * FROM job_postings
WHERE EXTRACT(MONTH FROM job_posted_date) = 12;


create schema another_one;

alter table
last_schema.june_job set schema another_one;

drop table

select job_id
from
december_job;


select 
count(job_title),
case
when job_location ='France' then 'Lagos'
when job_location ='Germany' then 'Oyo'
else 'Abk'
end as new
from job_postings
GROUP BY new
;


select  job_location
from job_postings
limit 100;




select *

from the_jobs
limit 200
;
select job_title
case
when salary_year_avg > 300000 then 'High Salary'
when salary_year_avg is between 199999 and 299999 then 'Standard Salary'
when salary_year_avg is between 100000 and 199999 then 'Low Salary'
else 'Lowest'
end
from the_jobs;


select salary_hour_avg, job_title,salary_year_avg
from the_jobs
where salary_year_avg> 350000;