-- One row per customer per fold: the (fold_set, fold_id, CustomerID) key must be unique.
SELECT
  fold_set,
  fold_id,
  CustomerID,
  COUNT(*) AS n_rows
FROM {{ ref('training_data') }}
GROUP BY fold_set, fold_id, CustomerID
HAVING COUNT(*) > 1
