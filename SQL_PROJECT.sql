
use pizzahut;

-- 1. Retrieve the total number of orders placed.

SELECT COUNT(order_id) AS T_orders
FROM orders;


-- 2. Calculate the total revenue generated from pizza sales.

SELECT 
    SUM(order_details.quantity * pizzas.price) AS total_sales
FROM
    order_details
        JOIN
    pizzas ON pizzas.pizza_id = order_details.pizza_id


-- 3. What are the top 5 most ordered pizzas?
SELECT pizza_id, SUM(quantity) AS total_sold
FROM order_details
GROUP BY pizza_id
ORDER BY total_sold DESC
LIMIT 5;


-- 4. Identify the highest-priced pizza.
SELECT pizza_types.name, pizzas.price
FROM pizza_types
JOIN pizzas ON pizza_types.pizza_type_id = pizza_types.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 5;


-- 4. How many orders were placed each day.
SELECT date, COUNT(order_id) AS total_orders
FROM orders
GROUP BY date
ORDER BY date;



-- 5.Identify the most common pizza size ordered.

SELECT pizzas.size,
COUNT(order_details.order_details_id) AS order_count
FROM pizzas JOIN
order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY order_count DESC;


-- 6.List the top 5 most ordered pizza types along with their quantities.

SELECT 
    pizzas.size,
    COUNT(order_details.order_details_id) AS order_count
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY order_count DESC;



-- 7. What is the total quantity of pizzas sold?
SELECT 
    SUM(quantity) AS total_pizzas_sold
FROM
    order_details;
    
    
    
    
-- 8. Low Selling Pizzas
SELECT pizza_id, SUM(quantity) AS total_sold
FROM order_details
GROUP BY pizza_id
ORDER BY total_sold asc
LIMIT 10;



-- INTERMIDIATE

-- 9. Join the necessary tables to find the total quantity of each pizza category ordered.

SELECT 
    pizza_types.category,
    SUM(order_details.quantity) AS quantity
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity DESC; 


-- 10. Determine the distribution of orders by hour of the day.
select 
    hour(order_time) as hour, count(order_id) as order_count
from orders
group by hour(order_time);



-- 11. Join relevant tables to find the category-wise distribution of pizzas.

select category, count(name) from pizza_types
group by category;

-- 12. Group the orders by date and calculate the average number of pizzas ordered per day.
select (avg(quantity)) as avg_pizza_ordered_per_day
from
(select orders.order_date, sum (order_details.quantity) as quantity
from orders  join order_details
on orders.order_id = order_details.order_id
group by orders.order_date) as order_quantity ;
















