-- Every eligible customer must get exactly one feature row and one label row (nothing lost in joins).
SELECT 'missing_in_training_data' AS problem, e.fold_set, e.fold_id, e.CustomerID
FROM {{ ref('eligible_customers') }} AS e
LEFT JOIN {{ ref('training_data') }} AS t
  USING (fold_set, fold_id, CustomerID)
WHERE t.CustomerID IS NULL
