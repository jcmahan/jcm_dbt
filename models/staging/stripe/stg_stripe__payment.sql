with 

source as (

    select * from {{ source('stripe', 'payment') }}

),

renamed as (

    select
        id AS payment_id,
        orderid AS order_id,
        paymentmethod AS payment_method,
        status AS payment_status,
        amount / 100 AS payment_amount,
        created AS created_at,
        _batched_at

    from source

)

select * from renamed