{{ config(materialized='table') }}

with orders as (
    select * from {{ source('demo', 'order_fact') }}
),

customers as (
    select * from {{ source('demo', 'dim_conf_customer') }}
)

select
    o.*,
    c.first_name,          -- pick the customer columns you need
    c.last_name,
    c.city as Customer_City,
    c.country
from orders o
left outer join customers c
    on o.customer_id = c.customer_id
where (o.line_profit > 100 and o.line_profit < 200)
