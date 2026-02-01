WITH raw_data AS (
    SELECT
        transactionid as purchase_id,
        playerid as purchase_player_id,
        purchasedatetime as purchase_datetime,
        purchaseamount as purchase_amount,
        itemid as purchase_item_id,
        itemcategory as purchase_item_category
    FROM 
        {{source('game_logs', 'game_purchases_logs')}}
)

SELECT * FROM raw_data