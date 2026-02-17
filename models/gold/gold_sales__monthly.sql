{{ config(alias='gold_sales__monthly') }}

with silver_orders as (
    select * from {{ ref('silver_orders') }}
)

select 
    date_trunc('month', order_date) as sales_month,
    product_category,
    sum(order_amount) as total_revenue
from silver_orders
group by 1, 2