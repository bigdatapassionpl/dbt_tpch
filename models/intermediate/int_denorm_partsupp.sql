SELECT
    ps.part_id,
    ps.supplier_id,
    ps.available_quantity,
    ps.supply_cost,

    p.part_name,
    p.part_type,
    p.size          AS part_size,
    p.container     AS part_container,
    p.retail_price  AS part_retail_price,
    p.manufacturer  AS part_manufacturer,
    p.brand         AS part_brand,

    s.supplier_name,
    s.address           AS supplier_address,
    s.nation_id         AS supplier_nation_id,
    s.phone_number      AS supplier_phone_number,
    s.account_balance   AS supplier_account_balance
FROM 
            {{ ref('stg_tpch__partsupp') }} AS ps
LEFT JOIN   {{ ref('stg_tpch__part') }}     AS p ON ps.part_id = p.part_id
LEFT JOIN   {{ ref('stg_tpch__supplier') }} AS s ON ps.supplier_id = s.supplier_id