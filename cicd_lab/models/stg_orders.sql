select
    order_id,
    customer_name,
    order_date,
    amount
from {{ ref('raw_orders') }}
