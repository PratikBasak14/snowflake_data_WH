-- This script sets up the Snowflake environment for the pharmaceutical logistics project. It creates a role, warehouse, database, schemas, and configures the necessary permissions for the project.

--Creating role
use role accountadmin;
create role if not exists pharma_role;
grant role pharma_role to role sysadmin;
grant role pharma_role to user PRATIK59;

-- Creating a warehouse and compute.
--Note: here i am using xsmall warehouse for personal project and for production use we can use medium or large warehouse based on the requirement and data size.
create warehouse if not exists pharma_wh
with
    warehouse_size = 'XSMALL',
    auto_suspend = 60,
    auto_resume = true,
    comment = 'warehouse for pharma logistics project';


-- Creating a database and schema
create database if not exists pharma_db;
grant usage on database pharma_db to role pharma_role;
grant all privileges on database pharma_db to role pharma_role;

-- Creating schemas (database.schema_name)
create schema if not exists pharma_db.bronze;
create schema if not exists pharma_db.silver;
create schema if not exists pharma_db.gold;

grant usage on warehouse pharma_wh to role pharma_role;
grant usage on all schemas in database pharma_db to role pharma_role;
grant all privileges on all schemas in database pharma_db to role pharma_role;

show schemas in database pharma_db;





-- Setting up the environment for the project
use role pharma_role;
use warehouse pharma_wh;
use schema pharma_db.bronze;

-- Creating the file format
create or replace file format pharma_csv_format
    type = 'csv'
    field_delimiter = ','
    skip_header = 1
    null_if = ('null', 'n/a', '')
    empty_field_as_null = true;

-- Creating the stage
create or replace stage pharma_raw_stage
    file_format = pharma_csv_format;


