SELECT
    e.fold_set, 
    e.fold_id, 
    e.CustomerID, 
    COUNT(v.InvoiceNo) AS label_visits,
    CASE WHEN COUNT(v.InvoiceNo) = 0 THEN 1 ELSE 0 END AS churned
  FROM
    {{ ref('eligible_customers') }} e
  JOIN {{ ref('folds') }} f
  USING (fold_set,fold_id)
  LEFT JOIN {{ ref('visits') }} v
    ON  v.CustomerID = e.CustomerID
    AND DATE(v.InvoiceDate) BETWEEN f.label_start AND f.label_end
  GROUP BY 1,2,3
