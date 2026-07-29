select
FTVOBUD_BUDG_TITLE,
FTVOBUD_COAS_CODE,
FTVOBUD_OBUD_CODE

from {{ ref('stg_finance_BudgetCode') }} as dim_budget_code