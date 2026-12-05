create database pizza_db;
use pizza_db;
select * from pizza_sales;
-- Total Revenue
select sum(total_price) as total_revenue from pizza_sales;
-- Average Order values
select sum(total_price) / count(distinct order_id) as Avg_order_Value from pizza_sales;
-- Total pizzas sold
select sum(quantity) as total_pizzas_sold from pizza_sales;
-- Total orders
select count(distinct order_id) as Total_order from pizza_sales; 
-- Average pizza per order
select sum(quantity) / count(distinct order_id) as Avg_pizza_per_order from pizza_sales;

-- Daily Trends for Total Orders
select dayname(str_to_date (order_date,"%d-%m-%y")) as Order_day, count(distinct order_id) as 
daily_trends from pizza_sales group by dayname(str_to_date(order_date,"%d-%m-%y"));
-- Monthly Trend for Orders
select monthname(str_to_date(order_date, "%d-%m-%y")) as Monthly_trends, count(distinct order_id) as Monthly_order
from pizza_sales group by monthname(str_to_date(order_date,"%d-%m-%y")); 

-- pizza of sales by pizza category
select* from pizza_sales;
select pizza_category, sum(quantity) from pizza_sales
group by pizza_category;

-- % of Sales by Pizza Category
select pizza_category, round(sum(quantity) *100.0 / (select sum(quantity) from pizza_sales),2)
as percentage_of_sales from pizza_sales group by pizza_category;

-- % of Sales by Pizza Size
select pizza_size,round(sum(quantity) * 100.0 / (select sum(quantity) from pizza_sales),2)
as percentage_of_pizza_size from pizza_sales group by pizza_size;
-- Top 5 Pizzas by Revenue
select * from pizza_sales;
select pizza_name, sum(total_price) as top_5_revenue from pizza_sales
group by pizza_name order by top_5_revenue desc limit 5;

--  Bottom 5 Pizzas by Revenue
select pizza_name,sum(total_price) as Bottom_5_pizza_revenue from pizza_sales 
group by pizza_name order by Bottom_5_pizza_revenue asc limit 5;

-- Top 5 Pizzas by Quantity
select pizza_name, sum(quantity)  as pizza_quantity from pizza_sales 
group by pizza_name order by pizza_quantity desc limit 5;

-- . Bottom 5 Pizzas by Quantity
select pizza_name, sum(quantity)  as pizza_quantity from pizza_sales 
group by pizza_name order by pizza_quantity asc limit 5;
select * from pizza_sales;
-- Top 5 Pizzas by Total Orders
select pizza_name,count(distinct order_id) as top_5_pizza_Total_orders from 
pizza_sales group by pizza_name order by top_5_pizza_Total_orders desc limit 5;

-- Bottom 5 Pizzas by Total Orders
 select pizza_name,count(distinct order_id) as Bottom_5_pizza_Total_orders from 
pizza_sales group by pizza_name order by Bottom_5_pizza_Total_orders asc limit 5;

-- 