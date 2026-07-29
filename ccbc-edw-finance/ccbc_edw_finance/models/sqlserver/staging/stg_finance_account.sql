{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('finance_fims', 'ftvacct') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation
