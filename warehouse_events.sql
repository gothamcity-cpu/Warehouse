with source as (
    select
        event_id,
        event_type,
        warehouse_id,
        product_id,
        quantity,
        unit_price,
        unit_cost,
        (unit_price - unit_cost) * quantity as gross_profit,
        event_timestamp,
        status
    from `testings-460515.Inventory.WarehouseEvents`
    where status is not null
),

final as (
    select
        *,
        date(event_timestamp) as event_date
    from source
)

select * from final