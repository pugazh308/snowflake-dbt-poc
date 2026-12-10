-- downstream project reads the upstream project's output as a source
select region_id, count(*) as orders, sum(amount) as revenue
from {{ source('proj_a', 'a_orders') }}
group by region_id
