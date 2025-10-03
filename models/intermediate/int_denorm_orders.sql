WITH line_items AS (
    SELECT
        order_id,
        CASE
            WHEN return_flag = 'R' THEN 1
            ELSE 0
        END AS is_returned
    FROM {{ ref('stg_tpch__lineitem') }}
),

returned_orders AS (
    SELECT
        order_id,
        MAX(is_returned) AS has_return
    FROM line_items
    GROUP BY order_id
)

SELECT
    o.order_id,
    o.order_status,
    om.description AS order_status_desc,
    o.order_date,
    o.order_priority,
    CAST(REPLACE(o.clerk_name, 'Clerk#', '') AS INT) AS clerk_id,
    o.total_price,
    o.comment,
    r.has_return,
    c.customer_name,
    c.account_balance AS customer_account_balance,
    c.market_segment AS customer_market_segment,
    c.nation_id AS customer_nation_id
FROM 
            {{ ref('stg_tpch__orders') }}       AS o
INNER JOIN  {{ ref('stg_tpch__customer') }}     AS c    ON o.customer_id = c.customer_id
LEFT JOIN   {{ ref('order_status_metadata') }}  AS om   ON om.order_status = om.order_status
LEFT JOIN   returned_orders AS r ON o.order_id = r.order_id


