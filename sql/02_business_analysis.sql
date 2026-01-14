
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


-- LOGISTICS PERFORMANCE
SELECT 
    c.customer_state AS state,
    ROUND(AVG(EXTRACT(DAY FROM (o.order_delivered_customer_date - o.order_purchase_timestamp)))::numeric, 2) AS avg_delivery_days
FROM olist_orders o
JOIN olist_customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered' 
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY avg_delivery_days DESC; 


-- TOP 5 SELLERS
SELECT 
    s.seller_city AS cidade_vendedor,
    s.seller_state AS estado,
    ROUND(SUM(oi.price)::numeric, 2) AS total_faturado,
    DENSE_RANK() OVER (ORDER BY SUM(oi.price) DESC) AS rank
FROM olist_order_items oi
JOIN olist_sellers s ON oi.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_city, s.seller_state
ORDER BY total_faturado DESC
LIMIT 5;
		
