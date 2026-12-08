SELECT * FROM  {{ ref('clean_transactions') }}
WHERE UnitPrice > 0
  AND StockCode NOT IN ('POST','M','C2','ADJUST','BANK CHARGES','DOT',
                        'TEST001','D','ADJUST2','TEST002')