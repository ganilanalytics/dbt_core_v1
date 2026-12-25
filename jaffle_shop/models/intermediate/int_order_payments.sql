{{config(materialized='ephemeral')}}

select
    order_id,
    sum(case when status = 'success' then amount end) as amount
from {{ ref('stg_payments') }}
group by 1