SELECT 
      DISTINCT 
      order_id,
      payment_method,
      order_item_id,
      order_timestamp,
      order_status,
      order_created_timestamp,
      order_updated_timestamp,
      order_is_active,
      order_processed_at,
      current_timestamp() as order_gold_processed_at
FROM
     {{ ref('obtb') }} 