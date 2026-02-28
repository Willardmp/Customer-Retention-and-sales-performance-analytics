/* ---------------------------------------------
VIEW 1 - Customer item and total contribution
-----------------------------------------------*/

CREATE VIEW vw_customer_item_summary AS 
SELECT 
     customer_id,
     product,

     SUM(quantity) AS total_units_per_product,
     SUM(total_revenue) AS total_amount_per_product,

     SUM(SUM(quantity)) OVER (PARTITION BY customer_id) AS total_units_per_customer,

     SUM(SUM(total_revenue)) OVER (PARTITION BY customer_id) AS total_amount_per_customer

FROM sales
GROUP BY 
     customer_id,
     product;


/*-----------------------------------------------
VIEW 2 - Customer retention (repeat customers)
-----------------------------------------------*/

CREATE VIEW vw_customer_lifetime_value AS
SELECT
     customer_id,
     COUNT(DISTINCT order_id) AS total_orders,
     CASE
         WHEN COUNT(DISTINCT order_id) > 1 THEN 'Repeat'
         ELSE 'One time'
     END AS customer_type
FROM sales
GROUP BY customer_id;


/*-------------------------------------------------
VIEW 3 - Customer lifetime value
--------------------------------------------------*/
CREATE VIEW vw_customer_liftime_value AS
SELECT 
     customer_id,
     COUNT(DISTINCT order_id) AS total_orders,
     SUM(total_revenue) AS lifetime_value,
     MIN(order_date) AS first_purchase_date,
     MAX(order_date) AS last_purchase_date,
     DATEDIFF(MONTH, MAX(order_date), MIN(order_date)) AS customer_lifetime_month
FROM sales
GROUP BY customer_id;

