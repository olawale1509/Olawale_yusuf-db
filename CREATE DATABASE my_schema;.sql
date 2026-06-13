CREATE DATABASE my_schema;
CREATE schema my_own_schema;
SET search_path to my_own_schema;

drop table my_own_schema.company_dim;
drop schema my_own_schema;
drop database postgres; -- can't drop the current db

-- to check 
SHOW search_path;
SELECT current_database();
SELECT CURRENT_USER;


CREATE schema new_schema;
SET search_path to new_schema;


CREATE TABLE company_dim
(
    company_id INT PRIMARY KEY,
    name TEXT,
    link TEXT,
    link_google TEXT,
    thumbnail TEXT
);
copy new_schema.company_dim
from 'C:\\csv_files\\company_dim.csv'
with(format csv, header true,delimiter ',' );

SELECT * from new_schema.company_dim;

CREATE TABLE skills_dim
(
    skill_id INT PRIMARY KEY,
    skills TEXT,
    type TEXT
);
copy skills_dim
from 'C:\\csv_files\\skills_dim.csv'
with(format csv, header true,delimiter ',' );

SELECT * FROM skills_dim;

CREATE TABLE job_postings_fact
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
    FOREIGN KEY (company_id) REFERENCES company_dim (company_id)
);

CREATE TABLE skills_job_dim
(
    job_id INT,
    skill_id INT,
    PRIMARY KEY (job_id, skill_id),
    FOREIGN KEY (job_id) REFERENCES job_postings_fact (job_id),
    FOREIGN KEY (skill_id) REFERENCES skills_dim (skill_id)
);

alter role postgres
set search_path= new_schema;

ALTER TABLE new_schema.company_dim OWNER TO postgres;
ALTER TABLE new_schema.skills_dim OWNER TO postgres;
ALTER TABLE new_schema.job_postings_fact OWNER TO postgres;
ALTER TABLE new_schema.skills_job_dim OWNER TO postgres;

CREATE INDEX idx_company_id
ON new_schema.job_postings_fact(company_id);

CREATE INDEX idx_skill_id
ON new_schema.skills_job_dim(skill_id);

CREATE INDEX idx_job_id
ON new_schema.skills_job_dim(job_id);