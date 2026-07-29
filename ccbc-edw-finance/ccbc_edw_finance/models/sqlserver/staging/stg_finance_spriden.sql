with
    source as (
        select * from {{ source('SATURN', 'spriden') }}
    ),

    transformation as (
        select * from source
    )

select *
from transformation
