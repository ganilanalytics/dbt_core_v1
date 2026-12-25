with orders as (
    select * from {{ ref('stg_orders') }}
),
payments as (
    select * from {{ ref('int_order_payments') }}
)
select
    o.order_id,
    o.customer_id,
    o.order_date,
    coalesce(p.amount, 0) as amount
from orders o
left join payments p using (order_id)