with clean_string_data as (
    SELECT 
        purchase_id,
        purchase_player_id,
        purchase_datetime,
        purchase_amount,
        {{ clean_string('purchase_item_category') }} as purchase_item_category,
        purchase_item_id,
        purchase_ingestion_timestamp
    FROM {{ref('stg_game_purchases_logs')}}
),

clean_item_data as (
    SELECT
        purchase_id,
        purchase_player_id,
        purchase_datetime,
        purchase_amount,
        {{ clean_item_category('purchase_item_category') }} as purchase_item_category,
        purchase_item_id,
        purchase_ingestion_timestamp
    FROM clean_string_data
)

    SELECT
        purchase_id,
        purchase_player_id,
        purchase_datetime,
        purchase_amount,
        purchase_item_category,
        purchase_item_id,
        purchase_ingestion_timestamp
    FROM clean_item_data