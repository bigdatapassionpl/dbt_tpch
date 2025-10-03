SELECT
	n.nation_id,
    n.NATION_NAME,
    r.REGION_NAME,
    nm.nation_group,
    nm.currency,
    nm.iso_code,
    nm.is_in_eu,
    nm.notes as nation_notes,
    rm.region_type,
    rm.region_code,
    rm.has_operations,
    rm.notes as region_notes
FROM
            {{ ref('stg_tpch__nation') }}       AS n
INNER JOIN  {{ ref('stg_tpch__region') }}       AS r    ON n.region_id = r.region_id
INNER JOIN  {{ ref('nation_metadata') }}        AS nm   ON nm.nation_name = n.nation_name
INNER JOIN  {{ ref('region_metadata') }}        AS rm   ON rm.region_name = r.region_name