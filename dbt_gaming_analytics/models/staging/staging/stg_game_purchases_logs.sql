{{ config(
    materialized = 'incremental',
    unique_key   = 'purchase_id',
    on_schema_change = 'fail'
) }}

WITH source AS ( 
    SELECT 
        transactionid as purchase_id,
        playerid as purchase_player_id,
        CASE
    -- DD-MM-YYYY HH:MI
            WHEN REGEXP_LIKE(purchasedatetime, '^\d{2}-\d{2}-\d{4}\s\d{2}:\d{2}')
                THEN TRY_TO_TIMESTAMP(purchasedatetime, 'DD-MM-YYYY HH24:MI')

    -- DD-MM-YYYY
            WHEN REGEXP_LIKE(purchasedatetime, '^\d{2}-\d{2}-\d{4}$')
                THEN TRY_TO_TIMESTAMP(purchasedatetime, 'DD-MM-YYYY')

        -- fallback (ISO / normal timestamps)
            ELSE TRY_TO_TIMESTAMP(purchasedatetime)
        END AS purchase_datetime,
        NULLIF(
            REGEXP_REPLACE(purchaseamount, '[^0-9.]', ''),
            ''
        )::FLOAT AS purchase_amount,
        itemid as purchase_item_id,
        itemcategory as purchase_item_category,
        CURRENT_TIMESTAMP(2) as purchase_ingestion_timestamp
        FROM {{source('game_logs','game_purchases_logs')}}

        {% if is_incremental() %}
      WHERE purchase_ingestion_timestamp >= dateadd(DAY, -2, (SELECT MAX(purchase_ingestion_timestamp) FROM {{ this }}))
        {% endif %}

),

deduplicated_data AS (
    SELECT 
        purchase_id,
        purchase_player_id,
        purchase_datetime,
        purchase_amount,
        purchase_item_category,
        purchase_item_id,
        purchase_ingestion_timestamp
    FROM
        source
    QUALIFY ROW_NUMBER() OVER (PARTITION BY purchase_id ORDER BY purchase_ingestion_timestamp desc) = 1
)

SELECT 
    purchase_id,
    purchase_player_id,
    purchase_datetime,
    purchase_amount,
    purchase_item_category,
    purchase_item_id,
    purchase_ingestion_timestamp
FROM
    deduplicated_data