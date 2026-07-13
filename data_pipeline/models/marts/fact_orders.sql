SELECT 
    ord.*,
    ois.gross_item_sales_amount,
    ois.item_discount_amount
FROM 
{{ ref('stg_tpch_orders') }} as ord
JOIN
{{ ref('int_order_summary_items') }} as ois
ON  ord.order_key = ois.order_key
order by order_date