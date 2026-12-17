WITH paid AS (
    SELECT order_id, SUM(cents) AS gross
    FROM charges WHERE status='paid' GROUP BY order_id
), returned AS (
    SELECT order_id, SUM(cents) AS refunded
    FROM refunds GROUP BY order_id
)
SELECT o.region, COUNT(*) AS order_count,
       SUM(COALESCE(p.gross,0)) AS gross_cents,
       SUM(COALESCE(r.refunded,0)) AS refund_cents,
       SUM(COALESCE(p.gross,0)-COALESCE(r.refunded,0)) AS net_cents
FROM orders o
LEFT JOIN paid p ON p.order_id=o.id
LEFT JOIN returned r ON r.order_id=o.id
GROUP BY o.region ORDER BY o.region;
