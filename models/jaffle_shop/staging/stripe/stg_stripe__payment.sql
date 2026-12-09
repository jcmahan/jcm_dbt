WITH source as (
    select * from {{ source('stripe', 'payment')}}
), 

renamed AS 
(
    SELECT
        id as payment_id, 
        orderid AS order_id, 
        paymentmethod as payment_method,
        status as payment_status,  
        amount as payment_amount, 
        created as payment_created, 
        _batched_at
        
FROM
    raw.stripe.payment
)
select * from renamed