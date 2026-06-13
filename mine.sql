

-- Create company_dim table with primary key
CREATE TABLE company_dim
(
    company_id INT PRIMARY KEY,
    name TEXT,
    link TEXT,
    link_google TEXT,
    thumbnail TEXT
);
COPY company_dim
from 'C:\\csv_files\\company_dim.csv'
with(format csv, header true,delimiter ',' );


SELECT*from company_dim;

-- Create skills_dim table with primary key
CREATE TABLE skills_dim
(
    skill_id INT PRIMARY KEY,
    skills TEXT,
    type TEXT
);
copy my_schema.skills_dim
from 'C:\\csv_files\\skills_dim.csv'
with(format csv, header true,delimiter ',' );

SELECT*
FROM my_schema.skills_dim;

-- Create job_postings_fact table with primary key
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
    FOREIGN KEY (company_id) REFERENCES public.company_dim (company_id)
);
copy job_postings_fact
from 'C:\\csv_files\\job_postings_fact.csv'
with(format csv, header true,delimiter ',' );

SELECT *
FROM job_postings_fact;

-- Create skills_job_dim table with a composite primary key and foreign keys

CREATE TABLE skills_job_dim
(
    job_id INT,
    skill_id INT,
    PRIMARY KEY (job_id, skill_id),
    FOREIGN KEY (job_id) REFERENCES public.job_postings_fact (job_id),
    FOREIGN KEY (skill_id) REFERENCES public.skills_dim (skill_id)
);
copy skills_job_dim
from 'C:\\csv_files\\skills_job_dim.csv'
with(format csv, header true,delimiter ',' );

select *
FROM skills_job_dim;

-- Set ownership of the tables to the postgres user
ALTER TABLE company_dim OWNER to postgres;
ALTER TABLE skills_dim OWNER to postgres;
ALTER TABLE .job_postings_fact OWNER to postgres;
ALTER TABLE skills_job_dim OWNER to postgres;

-- Create indexes on foreign key columns for better performance
CREATE INDEX idx_company_id ON public.job_postings_fact (company_id);
CREATE INDEX idx_skill_id ON public.skills_job_dim (skill_id);
CREATE INDEX idx_job_id ON public.skills_job_dim (job_id);




