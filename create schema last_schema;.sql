create schema last_schema;
alter role postgres
set search_path= last_schema;

CREATE TABLE companies
(
    company_id INT PRIMARY KEY,
    name TEXT,
    link TEXT,
    link_google TEXT,
    thumbnail TEXT
);




CREATE TABLE job_postings
(
    job_id INT PRIMARY KEY,
    company_id INT,
    job_title_short VARCHAR(255),
    job_title TEXT,
    job_location TEXT,
    job_via TEXT,
    job_schedule_type TEXT,
    job_work_from_home BOOLEAN,
    search_location TEXT,
    job_posted_date TIMESTAMP,
    job_no_degree_mention BOOLEAN,
    job_health_insurance BOOLEAN,
    job_country TEXT,
    salary_rate TEXT,
    salary_year_avg NUMERIC,
    salary_hour_avg NUMERIC,
    FOREIGN KEY (company_id) REFERENCES companies (company_id)
);
copy companies
from 'C:\\csv_files\\company_dim.csv'
with(format csv,header true,delimiter ',')

copy job_postings
from 'C:\\csv_files\\job_postings_fact.csv'
with(format csv,header true,delimiter ',')


copy skill
from 'C:\\csv_files\skills_dim.csv'
with(format csv,header true,delimiter ',')


copy skills_job
from 'C:\\csv_files\skills_job_dim.csv'
with(format csv,header true,delimiter ',')


select *
from job_postings
limit 100;

drop SCHEMA new_schema cascade;


with my_sample as(
select job_schedule_type, avg(salary_hour_avg) perHour,avg(salary_year_avg) perYear
FROM job_postings
where job_posted_date >'2023-06-01'::date
group by job_schedule_type
)
select count(*)
from my_sample;


SELECT
job_title as title,
job_location as location,
job_posted_date  at time zone 'utc' at time zone 'wat' as date,
extract(month from job_posted_date) as month,
extract(year from job_posted_date) as year
from 
job_postings
LIMIT 5;

select 
count(job_id),
extract(month from job_posted_date at time zone 'utc' at time zone 'wat') as months,
job_posted_date at time zone 'utc' at time zone 'pst' as new_date,
extract(year from job_posted_date)
from job_postings
group by months
;

select 
count(job_id) counts,
extract(month from job_posted_date at time zone 'utc' at time zone 'pst') as months
from job_postings
GROUP BY months
order by months desc
;


select 
count(job_id) counts,
extract(month from job_posted_date at time zone 'utc' at time zone 'pst') as months
from job_postings
where job_posted_date >= '2023-01-02'::date
and 
job_posted_date < '2023-07-01'::date
GROUP BY months
order by months desc
;


select c.name, jp.job_health_insurance
from
job_postings jp
join companies c 
on jp.company_id = c.company_id
where 
jp.job_health_insurance = 'true'::boolean
and 
 extract(quarter from jp.job_posted_date)=2
and 
extract(year from jp.job_posted_date)=2023
limit 200
;

create table january_job as
select *
from job_postings
where extract(month from job_posted_date)=1

;

select *
from
job_postings;

