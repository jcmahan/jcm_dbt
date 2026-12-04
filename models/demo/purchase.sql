{{ 
    config
    (
        materialized = 'incremental',
        incremental_strategy = 'merge',
        unique_key = 'purchase_id',
        merge_exclude_columns = ['insert_dts']
    )
}}

with purchase_src as (
    select
        purchase_id, 
        purchase_date, 
        purchase_status,
        created_at, 
        current_timestamp AS insert_dts,
        current_timestamp AS update_dts
    from
        {{source('purchase', 'purchase_src')}}
)
select * from purchase_src

{% if is_incremental()%}
    where created_at > (select MAX(update_dts) from {{this}})
{% endif %}