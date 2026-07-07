
{{
    config(
        materialized= 'incremental',
        unique_key= 'customer_id'
    )
}}

SELECT * ,
     current_timestamp() as processed_at 
FROM 
     {{ source('walmart_databricks','customers')}} 

{% if is_incremental()%}
   where updated_timestamp > (select coalesce(max(updated_timestamp),'1970-01-01')  from {{ this }})
{% endif %}