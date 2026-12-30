-- SQLite: one row per delivered order.
-- Aggregate reviews first because an order can have multiple reviews.
SELECT o.order_id,
       c.customer_state,
       ROUND(julianday(o.order_delivered_customer_date) -
             julianday(o.order_purchase_timestamp), 2) AS delivery_days,
       CASE WHEN DATE(o.order_delivered_customer_date) >
                 DATE(o.order_estimated_delivery_date)
            THEN 1 ELSE 0 END AS is_late,
       r.review_score
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN (
    SELECT order_id, AVG(review_score) AS review_score
    FROM reviews
    GROUP BY order_id
) r ON o.order_id = r.order_id
WHERE o.order_status = 'delivered'
  AND o.order_purchase_timestamp IS NOT NULL
  AND o.order_delivered_customer_date IS NOT NULL
  AND o.order_estimated_delivery_date IS NOT NULL
  AND julianday(o.order_delivered_customer_date) >=
      julianday(o.order_purchase_timestamp)
  AND DATE(o.order_estimated_delivery_date) IS NOT NULL;
