


{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('finance_fims', 'ftvatyp') }}
    ),

    transformation as (
        select * from source
    )

select * from transformation

