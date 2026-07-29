{{ config(
    materialized='table'
) }}

select

    d.DATE_KEY,

    ca.CHART_OF_ACCOUNTS_KEY,

    f.FUND_KEY,
    o.ORGANIZATION_KEY,
    a.ACCOUNT_KEY,
    p.PROGRAM_KEY,
    l.LOCATION_KEY,
    v.VENDOR_KEY,
    po.FPBPOHD_CODE as PO_NUMBER,

    po.FPBPOHD_VEND_PIDM as VENDOR_PIDM,

    po.FPRPODT_ITEM as PO_ITEM,

    po.FPRPODA_SEQ_NUM as PO_DISTRIBUTION_SEQ,

    po.FPRPODT_COMM_CODE,
    po.FPRPODT_COMM_DESC,

    po.FPRPODT_QTY,

    po.FPRPODT_UNIT_PRICE,

    po.PO_AMOUNT,

    po.LIQUIDATED_AMOUNT,

    po.REMAINING_AMOUNT,

    po.FPRPODA_AMT as DISTRIBUTION_AMOUNT,

    po.FPRPODA_ENCB_ADJT_AMT,

    po.DAYS_OPEN,

    case
        when po.DAYS_OPEN <= 30 then '0-30 Days'
        when po.DAYS_OPEN <= 60 then '31-60 Days'
        when po.DAYS_OPEN <= 90 then '61-90 Days'
        else '90+ Days'
    end as PO_AGING_BUCKET,

    po.FPBPOHD_APPR_IND,
    po.FPBPOHD_CLOSED_IND,
    po.FPBPOHD_CANCEL_IND,
    po.FPBPOHD_COMPLETE_IND,

    getdate() as DW_CREATED_DATE,
    null as DW_UPDATED_DATE

from {{ ref('init_FactPurchaseOrder') }} po

left join {{ ref('mart_DimDate') }} d
    on cast(po.FPBPOHD_PO_DATE as date) = d.CALENDAR_DATE

left join {{ ref('mart_DimChartOfAccounts') }} ca
    on po.FPRPODA_COAS_CODE = ca.FTVCOAS_COAS_CODE
   and po.FPBPOHD_PO_DATE >= ca.FTVCOAS_EFF_DATE
   and po.FPBPOHD_PO_DATE <= ca.FTVCOAS_END_DATE

left join {{ ref('mart_DimFund') }} f
    on po.FPRPODA_COAS_CODE = f.FTVFUND_COAS_CODE
   and po.FPRPODA_FUND_CODE = f.FTVFUND_FUND_CODE
   and po.FPBPOHD_PO_DATE >= f.FTVFUND_EFF_DATE
   and po.FPBPOHD_PO_DATE <= f.FTVFUND_END_DATE

left join {{ ref('mart_DimOrganization') }} o
    on po.FPRPODA_COAS_CODE = o.FTVORGN_COAS_CODE
   and po.FPRPODA_ORGN_CODE = o.FTVORGN_ORGN_CODE
   and po.FPBPOHD_PO_DATE >= o.FTVORGN_EFF_DATE
   and po.FPBPOHD_PO_DATE <= o.FTVORGN_END_DATE

left join {{ ref('mart_DimAccount') }} a
    on po.FPRPODA_COAS_CODE = a.FTVACCT_COAS_CODE
   and po.FPRPODA_ACCT_CODE = a.FTVACCT_ACCT_CODE
   and po.FPBPOHD_PO_DATE >= a.FTVACCT_EFF_DATE
   and po.FPBPOHD_PO_DATE <= a.FTVACCT_END_DATE

left join {{ ref('mart_DimProgram') }} p
    on po.FPRPODA_COAS_CODE = p.FTVPROG_COAS_CODE
   and po.FPRPODA_PROG_CODE = p.FTVPROG_PROG_CODE
   and po.FPBPOHD_PO_DATE >= p.FTVPROG_EFF_DATE
   and po.FPBPOHD_PO_DATE <= p.FTVPROG_END_DATE

left join {{ ref('mart_DimLocation') }} l
    on po.FPRPODA_COAS_CODE = l.FTVLOCN_COAS_CODE
   and po.FPRPODA_LOCN_CODE = l.FTVLOCN_LOCN_CODE
   and po.FPBPOHD_PO_DATE >= l.FTVLOCN_EFF_DATE
   and po.FPBPOHD_PO_DATE <= l.FTVLOCN_END_DATE

left join {{ ref('mart_DimVendor') }} v
    on po.FPBPOHD_VEND_PIDM = v.VENDOR_PIDM
   and po.FPBPOHD_PO_DATE >= v.FTVVEND_EFF_DATE
   and po.FPBPOHD_PO_DATE <= v.FTVVEND_END_DATE