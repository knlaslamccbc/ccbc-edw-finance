{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('finance_baninst1', 'xf_grant_incep_date') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation