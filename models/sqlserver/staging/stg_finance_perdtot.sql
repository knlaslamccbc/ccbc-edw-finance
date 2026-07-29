{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('payroll', 'perdtot') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation