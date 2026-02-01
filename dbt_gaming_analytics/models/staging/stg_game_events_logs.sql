with raw_data as (
    SELECT 
        eventid as event_id
        ,eventtime as event_time
        ,device as event_device
        ,eventtype as event_type
        ,playerid as event_player_id
        ,revenueamount as event_revenue_amount
    FROM 
        {{source('game_logs', 'game_events_logs')}}
)

SELECT 
    event_id
    ,event_time
    ,event_device
    ,event_type
    ,event_player_id
    ,event_revenue_amount
 FROM raw_data
