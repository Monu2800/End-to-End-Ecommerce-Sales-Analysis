ALTER USER 'root'@'localhost' IDENTIFIED BY '123456'; 
FLUSH PRIVILEGES;
use ecommerce;
select * from orders;
-- Total Orders
select count(*) as Total_orders from orders;
-- Total Sales
select sum(Net_amount) as Total_Sales from orders;
-- Top Product
select 
product,sum(net_amount) as sales
from orders
group by product
order by sales desc;
-- Top Cities
select city, sum(net_amount) as sales
from orders
group by city
order by sales desc;
-- Monthly Sales
select month, sum(net_amount) as sales
from orders
group by month;
-- Highest Profit Product
select product, sum(profit) as total_profit
from orders
group by product
order by total_profit desc;
-- Payment Mode Distribution
select payment_mode, count(*) as total_orders
from orders
group by payment_mode; 
-- Cancelled Orders
select * from orders where order_status = 'cancelled';