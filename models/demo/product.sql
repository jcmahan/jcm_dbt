{{
    config
    (
        materialized = 'incremental', 
        incremental_strategy = 'delete+insert',
        unique_key = 'product_id'
    )
}}

with product_src as (
    select 
    product_id,
    product_name,
    product_price, 
    created_at,
    current_timestamp as insert_dts
    from         
        {{source('product', 'product_src')}}

)

select * from product_src

{% if is_incremental() %}
    where created_at > (select MAX(insert_dts) from {{this}})
{% endif %}