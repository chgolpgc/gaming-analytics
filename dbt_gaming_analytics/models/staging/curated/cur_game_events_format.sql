WITH clean_string_data AS (
    SELECT 
    event_id,
    event_time,
    {{ clean_string('event_device') }} as event_device,
    {{ clean_string('event_type') }} as event_type,
    event_player_id,
    event_revenue_amount,
    event_ingestion_timestamp
    FROM 
        {{ref('stg_game_events_logs')}}
),
clean_event_data AS (
    SELECT 
    event_id,
    event_time,
    {{ clean_event_device('event_device') }} as event_device,
    {{ clean_event_type('event_type') }} as event_type,
    event_player_id,
    event_revenue_amount,
    event_ingestion_timestamp
    FROM 
        clean_string_data
)
SELECT 
    event_id
    ,event_time
    ,event_device
    ,event_type
    ,event_player_id
    ,event_revenue_amount
    ,event_ingestion_timestamp

 FROM clean_event_data