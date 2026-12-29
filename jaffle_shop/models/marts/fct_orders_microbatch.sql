{{ config(
    materialized='incremental',
    incremental_strategy='microbatch',
    event_time='order_date',
    begin='2018-01-01',
    batch_size='month',
    lookback=1
) }}

select * from {{ ref('stg_orders') }}