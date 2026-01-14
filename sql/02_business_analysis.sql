
-- TOP 10 CATEGORIES BY REVENUE (ENGLISH NAMES)
SELECT 
    t.product_category_name_english AS category, 
    COUNT(ooi.order_id) AS total_orders,
    ROUND(SUM(ooi.price)::numeric, 2) AS total_revenue
FROM olist_order_items ooi
JOIN olist_products op ON op.product_id = ooi.product_id
JOIN product_category_name_translation t ON op.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english  
ORDER BY total_revenue DESC
LIMIT 10;