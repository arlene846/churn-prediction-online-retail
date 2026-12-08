SELECT
  *
FROM {{ source('online_retail', 'raw_transactions') }}
WHERE
  (CustomerID is not null) AND (Not STARTS_WITH(InvoiceNo,'C'))