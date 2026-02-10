{{ config(
    materialized = 'incremental',
    unique_key   = 'event_id',
    on_schema_change = 'fail'
) }}

WITH source AS (
    SELECT
        eventid as event_id
        ,CAST(eventtime AS TIMESTAMP) AS event_time
        ,device AS event_device
        ,eventtype AS event_type
        ,playerid AS event_player_id
        ,NULLIF(
            REGEXP_REPLACE(revenueamount, '[^0-9.]', ''),
            ''
        )::FLOAT AS event_revenue_amount
        ,CURRENT_TIMESTAMP(2) as event_ingestion_timestamp

    FROM {{source('game_logs','game_events_logs')}}

        {% if is_incremental() %}
      WHERE event_ingestion_timestamp >= dateadd(DAY, -2, (SELECT MAX(event_ingestion_timestamp) FROM {{ this }}))
        {% endif %}
),
deduplicated_data AS (
    SELECT 
    event_id
    ,event_time
    ,event_device
    ,event_type
    ,event_player_id
    ,event_revenue_amount
    ,event_ingestion_timestamp
    FROM source
    QUALIFY row_number() OVER (PARTITION BY event_id ORDER BY event_ingestion_timestamp DESC) = 1

)

SELECT 
    event_id
    ,event_time
    ,event_device
    ,event_type
    ,event_player_id
    ,event_revenue_amount
    ,event_ingestion_timestamp
 FROM deduplicated_data
