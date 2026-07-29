{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('finance_fims', 'fgbopal') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation