SELECT
    c.customer_id,
    c.customer_name,
    c.address,
    c.nation_id,
    c.phone_number,
    c.account_balance,
    c.market_segment
FROM
    {{ ref('stg_tpch__customer') }}       AS c