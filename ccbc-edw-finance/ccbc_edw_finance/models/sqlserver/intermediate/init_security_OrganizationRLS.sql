{{ config(
    materialized='view'
) }}

select distinct

    user_principal_name,

    employee_id,

    organization_code,

    access_type,

    effective_date,

    cast(null as date) as expiration_date,

    cast(1 as bit) as is_active

from {{ ref('stg_security_OrganizationRLS') }}