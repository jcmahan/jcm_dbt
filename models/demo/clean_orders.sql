{{ 
    config
    (
        materialized = 'ephemeral'
    )
}}

with base_orders as (
    SELECT
        order_id, 
        order_date, 
        customer_id, 
        case when customer_name is null then 'n/a' else upper(customer_name) end as customer_name, 
        created_at
    FROM
        {{source('orders', 'base_orders')}}
    where 
        order_date IS NOT NULL
)
select * from base_orders