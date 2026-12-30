select
    customer_name,
    count(*) as order_count,
    sum(amount) as total_amount,
     max(order_date) as last_order_date
from {{ ref('stg_orders') }}
group by customer_name
