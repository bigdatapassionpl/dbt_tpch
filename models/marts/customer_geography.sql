SELECT
    c.customer_id,
    c.customer_name,
    c.market_segment,
    n.*
FROM
    {{ ref('int_denorm_customer') }} c
INNER JOIN {{ ref('int_denorm_nation') }} n ON c.nation_id = n.nation_id
