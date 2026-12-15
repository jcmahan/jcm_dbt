{{
    config
    (
        materialized = 'table'
    )
 }}
select {{ concat_macro('John', 'Smith')}} AS name