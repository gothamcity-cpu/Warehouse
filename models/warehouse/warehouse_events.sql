with source as (
    select
        event_id,
        event_type,
        warehouse_id,
        product_id,
        product_name,
        quantity,
        unit,
        supplier,
        destination,
        status,
        event_time
    from `testings-460515.Inventory.WarehouseEvents`
    where status is not null
),

final as (
    select
        *,
        date(event_time) as event_date
    from source
)

select * from final
