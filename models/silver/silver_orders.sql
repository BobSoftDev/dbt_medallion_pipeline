select 
    o.order_id,
    o.order_date,
    o.amount as order_amount,
    p.category as product_category
from {{ ref('raw_orders') }} o
left join {{ ref('raw_products') }} p on o.product_id = p.product_id