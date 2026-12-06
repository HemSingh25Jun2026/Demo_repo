{{ config(materialized='table') }}
with source as (
    select * from {{ source('demo', 'order_fact') }}
),
order_fact_subset as (
    select * from source
    limit 100
)
select * from order_fact_subset