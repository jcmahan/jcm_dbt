with payments as
(
    select * 
    from {{ ref('stg_stripe__payment') }}
    WHERE payment_status = 'success'
), 
pivoted as (
    select 
        order_id, 
        {%- set payment_methods = [ 'bank_transfer', 'coupon', 'credit_card', 'gift_card', 'bitcoin'] -%}
        {% for payment_method in payment_methods %}
        
            SUM(CASE WHEN payment_method = '{{payment_method}}' then payment_amount else 0 END) as {{payment_method}}_amount
                {%- if not loop.last -%}
                    ,
                {%- endif -%}
                 
        {% endfor %}

    from payments
    group by order_id

)
select * from pivoted