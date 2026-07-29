{{ config(
    materialized='table'
) }}


select

    {{ generate_surrogate_key([
        'user_principal_name',
        'organization_code'
    ]) }} as RLS_ORGANIZATION_KEY,

    user_principal_name,

    employee_id,

    organization_code,

    access_type,

    effective_date,

    expiration_date,

    is_active,

    getdate() as DW_CREATED_DATE,

    cast(null as datetime) as DW_UPDATED_DATE

from {{ ref('init_security_OrganizationRLS') }}
--where is_active = 1