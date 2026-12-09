with orders as (
    select * from {{ ref('stg_jaffle_shop__jaffle_orders') }}
), 
payment as (
    select * from {{ ref('stg_stripe__payment') }}
), 
order_payments as (
    select
        order_id, 
        sum(CASE WHEN payment_status = 'success' then payment_amount end) as amount
    FROM
        payment
    GROUP BY
        order_id
),
final AS (
    select
        orders.order_id, 
        orders.customer_id, 
        orders.order_date, 
        coalesce(order_payments.amount, 0) as amount
    FROM
        orders 
    LEFT JOIN
        order_payments using (order_id)
)
select * from final