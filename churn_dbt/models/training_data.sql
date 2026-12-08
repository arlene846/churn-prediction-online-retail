SELECT
  ft.*,
  l.label_visits,
  l.churned
FROM {{ ref('features') }} ft
JOIN {{ ref('labels') }} l 
USING (fold_set, fold_id, CustomerID)
