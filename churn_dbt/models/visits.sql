SELECT
  InvoiceNo,
  CustomerID,
  MIN(InvoiceDate) as InvoiceDate,
  SUM(Quantity) as Total_Quantity,
  SUM(Quantity * UnitPrice) as Spend,
  COUNT(Distinct StockCode) as ProductType
FROM  {{ ref('clean_transactions_v2') }}
GROUP BY InvoiceNo, CustomerID