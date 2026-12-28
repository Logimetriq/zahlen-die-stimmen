-- Kapitel 4 · Eine KI-Abfrage prüfen

SELECT COUNT(DISTINCT t.order_id) AS bestellungen,
       SUM(DISTINCT p.quantity * r.price) AS bestandswert_eur,
       100 * COUNT(r.price) / COUNT(*) AS abdeckung_prozent
FROM orders AS t
LEFT JOIN inventory_snapshots AS p
  ON p.warehouse_id = t.warehouse_id
 AND p.product_id = t.product_id
LEFT JOIN selected_product_prices AS r
  ON r.product_id = p.product_id
 AND r.price_date = p.snapshot_date
 AND r.currency = 'EUR'
WHERE r.price > 0;
