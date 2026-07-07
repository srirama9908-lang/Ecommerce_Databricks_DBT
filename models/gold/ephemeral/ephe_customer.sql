SELECT  
     DISTINCT
        customer_id,
        customer_first_name,
        customer_last_name,
        customer_email,
        customer_phone,
        customer_city,
        customer_province,
        customer_country,
        customer_updated_timestamp,
        customer_created_timestamp,
        current_timestamp() as customer_gold_processed_at
FROM
     {{ ref('obtb') }}