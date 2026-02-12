SELECT * from {{ ref('cur_game_events_format') }}
where event_time > current_timestamp()