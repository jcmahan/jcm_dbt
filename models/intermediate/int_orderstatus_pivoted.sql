WITH order_status AS (
    select
        *
    FROM 
        {{ ref('stg_jaffle_shop__orders') }}
),
pivoted as (
select 
    customer_id, 
    {%- set order_statuses = ['returned', 'completed', 'return_pending', 'shipped', 'placed'] -%} 
    {% for order_status in order_statuses %}
        count(case when order_status = '{{ order_status }}' then 1 else null end) as {{ order_status }}_count
            {%- if not loop.last -%}
                ,
            {%- endif -%}
                 
    {% endfor %}
from order_status
group by 1
order by 1

)
select * from pivoted