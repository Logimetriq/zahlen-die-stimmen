-- Kapitel 11 · Niemand darf verloren gehen

WITH orders_by_day AS (
  SELECT warehouse_id, product_id,
         received_date AS analysis_date,
         COUNT(*) AS order_count,
         SUM(order_amount_eur) AS order_amount_eur
  FROM order_fact
  GROUP BY warehouse_id, product_id, received_date
), inventory_by_day AS (
  SELECT warehouse_id, product_id,
         snapshot_date AS analysis_date,
         COUNT(*) AS inventory_rows,
         COUNT(inventory_value_eur) AS valued_rows,
         SUM(inventory_value_eur) AS known_value_eur
  FROM inventory_fact
  GROUP BY warehouse_id, product_id, snapshot_date
), all_groups AS (
  SELECT warehouse_id, product_id, analysis_date
  FROM orders_by_day
  UNION
  SELECT warehouse_id, product_id, analysis_date
  FROM inventory_by_day
)
SELECT g.warehouse_id, g.product_id, g.analysis_date,
       o.order_count, o.order_amount_eur,
       i.inventory_rows, i.valued_rows, i.known_value_eur
FROM all_groups AS g
LEFT JOIN orders_by_day AS o
  ON o.warehouse_id = g.warehouse_id
 AND o.product_id = g.product_id
 AND o.analysis_date = g.analysis_date
LEFT JOIN inventory_by_day AS i
  ON i.warehouse_id = g.warehouse_id
 AND i.product_id = g.product_id
 AND i.analysis_date = g.analysis_date
ORDER BY g.analysis_date, g.warehouse_id, g.product_id;
