SELECT
  *
FROM {{ ref('clean_transactions_v2') }} 
WHERE UnitPrice <= 0 OR StockCode in ('POST','M','C2','ADJUST','BANK CHARGES','DOT','TEST001','D','ADJUST2','TEST002')