{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('payroll', 'ptrcaln') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation
