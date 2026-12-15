{{
  config
  (
    materialized = 'table'
  )  
  }}

with customer_src as (
    SELECT
    customer_id, 
    first_name,
    last_name, 
    email, 
    phone,
    country, 
    created_at,
    current_timestamp AS insert_dts
    FROM 
    {{source('customer', 'CUSTOMER_SRC')}}
)
select * from customer_src;