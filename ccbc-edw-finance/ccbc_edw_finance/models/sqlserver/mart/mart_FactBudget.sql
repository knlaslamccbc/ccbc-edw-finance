{{ config(materialized='table') }}

select
    ca.CHART_OF_ACCOUNTS_KEY,
    b.fgbopal_fsyr_code as fiscal_year,
    f.fund_key,
    o.organization_key,
    a.account_key,
    p.program_key,
    l.location_key,
    d.date_key, 
    b.fgbopal_14_adopt_bud      as adopted_budget,
    b.fgbopal_14_bud_adjt       as budget_adjustment,
    b.fgbopal_14_acctd_bud      as total_budget,
    b.fgbopal_14_ytd_actv       as total_actual_expenses,
    b.fgbopal_14_encumb         as encumbrances,
    b.fgbopal_14_bud_rsrv       as budget_reservations,
    b.fgbopal_14_temp_bud       as temporary_budget,
    b.fgbopal_14_grant_actv     as grant_activity

from {{ ref('init_FactBudgetActivity') }} b
left join {{ ref('mart_DimFund') }} f          
  on b.fgbopal_coas_code = f.FTVFUND_COAS_CODE
 and b.FGBOPAL_FUND_CODE = f.FTVFUND_FUND_CODE
 and b.fgbopal_activity_date >= f.FTVFUND_EFF_DATE
 and b.fgbopal_activity_date <= f.FTVFUND_END_DATE

left join {{ ref('mart_DimOrganization') }} o
    on b.fgbopal_orgn_code = o.ftvorgn_orgn_code
    and b.fgbopal_coas_code = o.ftvorgn_coas_code
   and b.fgbopal_activity_date >= o.ftvorgn_eff_date
 and b.fgbopal_activity_date <= o.FTVORGN_END_DATE

left join {{ ref('mart_DimAccount') }} a
    on b.fgbopal_acct_code = a.ftvacct_acct_code
     and b.fgbopal_coas_code = a.ftvacct_coas_code
   and b.fgbopal_activity_date >= a.ftvacct_eff_date
 and b.fgbopal_activity_date <= a.FTVACCT_END_DATE
           

left join {{ ref('mart_DimProgram') }} p
    on b.fgbopal_prog_code = p.ftvprog_prog_code
    and b.fgbopal_coas_code = p.ftvprog_coas_code
   and b.fgbopal_activity_date >= p.ftvprog_eff_date
 and b.fgbopal_activity_date <= p.FTVPROG_END_DATE

   left join {{ ref('mart_DimLocation') }} l
    on b.fgbopal_locn_code = l.ftvlocn_locn_code
    and b.fgbopal_coas_code = l.ftvlocn_coas_code
   and b.fgbopal_activity_date >= l.ftvlocn_eff_date
 and b.fgbopal_activity_date <= l.FTVLOCN_END_DATE

    left join {{ ref('mart_DimChartOfAccounts') }} ca
    on b.fgbopal_coas_code = ca.CHART_OF_ACCOUNTS_KEY   
   and b.fgbopal_activity_date >=ca.FTVCOAS_EFF_DATE
 and b.fgbopal_activity_date <= ca.FTVCOAS_END_DATE

 
left join {{ ref('mart_DimDate') }} d
    on cast(b.fgbopal_activity_date as date) = d.CALENDAR_DATE

         
