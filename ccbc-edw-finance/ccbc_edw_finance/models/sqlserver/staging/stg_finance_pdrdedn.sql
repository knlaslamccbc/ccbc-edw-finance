{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('payroll', 'pdrdedn') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation
