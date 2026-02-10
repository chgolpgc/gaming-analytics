WITH curated_data AS (
    SELECT 

*

    FROM 
        {{ref('stg_game_events_logs')}}


)

SELECT * FROM curated_data