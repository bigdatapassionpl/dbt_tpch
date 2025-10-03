SELECT
    o.order_id,
    o.customer_id,
    c.customer_name,
    c.market_segment,
    o.order_date,
    o.order_status,
    o.ship_priority,
    SUM(l.extended_price * (1 - l.discount)) AS discounted_price,
    COUNT(*) AS num_line_items,
    AVG(l.discount) AS avg_discount,
    MAX(CASE WHEN l.return_flag = 'R' THEN 1 ELSE 0 END) AS has_return
FROM
    {{ ref('stg_tpch__orders') }} o
JOIN {{ ref('stg_tpch__customer') }} c ON o.customer_id = c.customer_id
JOIN {{ ref('stg_tpch__lineitem') }} l ON o.order_id = l.order_id
GROUP BY
    o.order_id, o.customer_id, c.customer_name, c.market_segment,
    o.order_date, o.order_status, o.ship_priority