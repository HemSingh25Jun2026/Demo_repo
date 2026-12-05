{{ config(materialized='table') }}

with source as (

    select * from {{ source('demo', 'my_first_dbt_model') }}

),

renamed as (

    select
        id
    from source

)

select * from renamed