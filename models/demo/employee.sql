{{
    config(
        materialized='table'
    )
}}

with employee as 
(
    SELECT 
        EMPID as emp_id, 
        split_part(NAME, ' ',1) AS emp_first_name, 
        split_part(NAME, ' ',2) AS emp_last_name, 
        SALARY as emp_salary, 
        HIREDATE AS emp_hiredate, 
        split_part(ADDRESS, ',',1) as emp_street, 
        split_part(ADDRESS, ',',2) as emp_city, 
        split_part(ADDRESS, ',',3) AS emp_country, 
        split_part(ADDRESS, ',',4) AS emp_zipcode
    -- FROM DBT_DB.PUBLIC.EMPLOYEE_RAW
    FROM  {{source('employee', 'EMPLOYEE_RAW')}}
)
select * from employee; 