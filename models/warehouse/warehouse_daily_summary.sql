with events as (
    select * from {{ ref('warehouse_events') }}
),

daily_summary as (
    select
        event_date,
        warehouse_id,
        event_type,
        count(*) as total_events,
        sum(quantity) as total_quantity,
        countif(status = 'completed') as completed_events,
        countif(status = 'pending') as pending_events
    from events
    group by event_date, warehouse_id, event_type
)

select * from daily_summary
