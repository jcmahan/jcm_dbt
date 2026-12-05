{{
    config
    (
        materialized = 'table'
    )
}}

with session_src as (
    SELECT
        session_id, 
        user_id, 
        browser, 
        device_type, 
        b.country_name as country_name,
        b.continent as continent, 
        b.currency AS currency, 
        start_time, 
        end_time, 
        pages_visited,
        current_timestamp as insert_dts
    FROM
        {{source('session', 'session_src')}} a 
        left join {{ref('country_code')}} b
        on a.country_code = b.country_code

)
select * from session_src; 