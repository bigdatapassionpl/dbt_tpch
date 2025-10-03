SELECT
    p.part_id,
    p.part_name,
    p.part_type,
    p.manufacturer,
    p.brand,
    SUM(l.quantity) AS total_quantity_sold,
    AVG(l.discount) AS avg_discount,
    AVG(ps.supply_cost) AS avg_supply_cost,
    SUM(l.extended_price * (1 - l.discount)) AS total_revenue,
    SUM((l.extended_price * (1 - l.discount)) - ps.supply_cost * l.quantity) AS gross_margin
FROM
    {{ ref('stg_tpch__part') }} p
JOIN {{ ref('stg_tpch__lineitem') }} l ON p.part_id = l.part_id
JOIN {{ ref('stg_tpch__partsupp') }} ps ON l.part_id = ps.part_id AND l.supplier_id = ps.supplier_id
GROUP BY
    p.part_id, p.part_name, p.part_type, p.manufacturer, p.brand
