SELECT * from {{ref('cur_game_purchases_format')}}
where purchase_amount < 0 