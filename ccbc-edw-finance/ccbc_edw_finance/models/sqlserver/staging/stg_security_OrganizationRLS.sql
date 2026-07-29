{{ config(
    materialized='view'
) }}

with employees as (

    select
        spriden_pidm,
        spriden_id as employee_id
    from {{ source('SATURN', 'spriden') }}
    where spriden_change_ind is null

),

emails as (

    select
        goremal_pidm,
        lower(ltrim(rtrim(goremal_email_address))) as user_principal_name
    from {{ source('GENERAL', 'goremal') }}
    where goremal_status_ind = 'A'
      --and goremal_preferred_ind = 'Y'
      and goremal_email_address is not null

),

jobs as (

    select
        nbrjobs_pidm,
        nbrjobs_orgn_code_ts,
        nbrjobs_supervisor_pidm,
        nbrjobs_effective_date
    from {{ source('POSNCTL', 'nbrjobs') }}
    where nbrjobs_status = 'A'

),

employee_access as (

    select distinct

        e.user_principal_name,
        p.employee_id,
        j.nbrjobs_orgn_code_ts as organization_code,
        'Employee' as access_type,
        j.nbrjobs_effective_date as effective_date

    from jobs j

    inner join employees p
        on j.nbrjobs_pidm = p.spriden_pidm

    inner join emails e
        on p.spriden_pidm = e.goremal_pidm

    where j.nbrjobs_orgn_code_ts is not null

),

manager_access as (

    select distinct

        mgr_email.user_principal_name,
        mgr_employee.employee_id,
        employee_job.nbrjobs_orgn_code_ts as organization_code,
        'Manager' as access_type,
        employee_job.nbrjobs_effective_date as effective_date

    from jobs employee_job

    inner join employees mgr_employee
        on employee_job.nbrjobs_supervisor_pidm =
           mgr_employee.spriden_pidm

    inner join emails mgr_email
        on mgr_employee.spriden_pidm =
           mgr_email.goremal_pidm

    where employee_job.nbrjobs_supervisor_pidm is not null
      and employee_job.nbrjobs_orgn_code_ts is not null

)

select *
from employee_access

union

select *
from manager_access