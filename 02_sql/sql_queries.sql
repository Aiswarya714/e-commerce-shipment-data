USE `e-commerce`;
SELECT * FROM train;
select count(*) as total_orders from train;
# to get the the unique values 
select distinct Mode_of_Shipment from train;
select distinct Warehouse_block from train;

# which mode of shipmentis mostly used
select Mode_of_Shipment, count(*) as total_orders from train group by Mode_of_Shipment order by total_orders DESC;

# average customer rating
select avg(customer_rating) as avg_rating from train;

# Count orders by product importance level
select Product_importance, count(*) as total_orders from train group by Product_importance order by total_orders DESC;

SELECT `Reached.on.Time_Y.N`, COUNT(*) FROM train GROUP BY `Reached.on.Time_Y.N`;

#to understand the delivery status
SELECT 
COUNT(*) AS total_orders,
SUM(`Reached.on.Time_Y.N`) AS late_orders,
COUNT(*) - SUM(`Reached.on.Time_Y.N`) AS on_time_orders,
ROUND(SUM(`Reached.on.Time_Y.N`) * 100 / COUNT(*),2) AS late_percentage
FROM train;

# to understand which mode of shipment show delay in delivery
SELECT 
Mode_of_Shipment,
COUNT(*) AS total_orders,
SUM(`Reached.on.Time_Y.N`) AS late_orders,
ROUND(SUM(`Reached.on.Time_Y.N`)*100/COUNT(*),2) AS late_percentage
FROM train
GROUP BY Mode_of_Shipment
ORDER BY late_percentage DESC;

# to understand which Warehouse block show delay in delivery
SELECT Warehouse_block, COUNT(*) AS total_orders, SUM(`Reached.on.Time_Y.N`) AS late_orders FROM train 
GROUP BY Warehouse_block
ORDER BY late_orders DESC;

# to understand which Product show delay in delivery
SELECT 
Product_importance,
COUNT(*) AS total_orders,
SUM(`Reached.on.Time_Y.N`) AS late_orders,
ROUND(SUM(`Reached.on.Time_Y.N`)*100/COUNT(*),2) AS late_percentage
FROM train
GROUP BY Product_importance;

# to understand wether the discount rate offered effect delay in delivery
SELECT 
CASE
WHEN Discount_offered >= 30 THEN 'High Discount'
WHEN Discount_offered BETWEEN 15 AND 29 THEN 'Medium Discount'
ELSE 'Low Discount'
END AS discount_category,
COUNT(*) AS total_orders,
SUM(`Reached.on.Time_Y.N`) AS late_orders,
ROUND(SUM(`Reached.on.Time_Y.N`)*100/COUNT(*),2) AS late_percentage 
FROM train
GROUP BY discount_category
order by late_percentage DESC;

# which gender group purchase more 
SELECT Gender,
AVG(Prior_purchases) AS avg_prior_purchases
FROM train
GROUP BY Gender;

# to filter data based on purchase 
select *  from train where Prior_purchases > 5;

ALTER TABLE train
CHANGE COLUMN `ï»¿ID` ID INT;

# to rank product based on price 
SELECT ID,
Cost_of_the_Product,
RANK() OVER (ORDER BY Cost_of_the_Product DESC) AS price_rank
FROM train;

# Assign row number for each shipment mode
SELECT ID,
Mode_of_Shipment,
ROW_NUMBER() OVER (PARTITION BY Mode_of_Shipment ORDER BY Cost_of_the_Product DESC) AS shipment_rank
FROM train;

# Calculate average cost per shipment mode using CTE
WITH shipment_cost AS (
SELECT Mode_of_Shipment,
AVG(Cost_of_the_Product) AS avg_cost
FROM train
GROUP BY Mode_of_Shipment
)

SELECT *
FROM shipment_cost
ORDER BY avg_cost DESC;

# Orders with cost higher than average cost
SELECT *
FROM train
WHERE Cost_of_the_Product >
(
SELECT AVG(Cost_of_the_Product)
FROM train
);

CREATE VIEW late_delivery_summary AS
SELECT Mode_of_Shipment,
COUNT(*) AS total_orders,
SUM(`Reached.on.Time_Y.N`) AS late_orders
FROM train
GROUP BY Mode_of_Shipment;

select * from late_delivery_summary;

CREATE VIEW customer_behavior AS
SELECT Gender,
AVG(Prior_purchases) AS avg_prior_purchases,
AVG(Customer_rating) AS avg_rating
FROM train
GROUP BY Gender;

select * from customer_behavior;