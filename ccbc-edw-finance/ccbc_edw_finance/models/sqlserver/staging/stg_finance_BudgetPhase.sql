{{ config(
    schema='staging',
    materialized='view'
) }}

with
    source as (
        select * from {{ source('finance_fims', 'ftvobph') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation