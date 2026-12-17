-- Two charges and two refunds produce four rows for order 1.
SELECT o.region, SUM(COALESCE(c.cents,0)-COALESCE(r.cents,0)) AS net_cents
FROM orders o
LEFT JOIN charges c ON o.id=c.order_id AND c.status='paid'
LEFT JOIN refunds r ON o.id=r.order_id
GROUP BY o.region ORDER BY o.region;
