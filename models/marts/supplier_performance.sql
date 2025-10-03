SELECT
    s.supplier_id,
    s.supplier_name,
    s.nation_id,
    n.nation_name,
    SUM(l.quantity) AS total_supplied_quantity,
    SUM(l.extended_price * (1 - l.discount)) AS total_revenue,
    COUNT(DISTINCT l.order_id) AS num_orders_served
FROM
    {{ ref('stg_tpch__supplier') }} s
JOIN {{ ref('stg_tpch__lineitem') }} l ON s.supplier_id = l.supplier_id
JOIN {{ ref('stg_tpch__nation') }} n ON s.nation_id = n.nation_id
GROUP BY
    s.supplier_id, s.supplier_name, s.nation_id, n.nation_name