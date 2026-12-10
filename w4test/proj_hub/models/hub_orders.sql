-- uses a dbt Hub package macro (dbt_utils)
select {{ dbt_utils.generate_surrogate_key(['order_id']) }} as hub_key, order_id
from {{ source('proj_a', 'a_orders') }}
