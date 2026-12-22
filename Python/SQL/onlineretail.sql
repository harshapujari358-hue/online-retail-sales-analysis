SELECT COUNT(*)
FROM onlineretail;

#sales performance
SELECT round(sum(total_price),2) as total_revenue,
count(distinct invoice_no) as total_orders,
sum(quantity) as total_order_sold,
count(distinct customer_id) as total_customers
from onlineretail 
where quantity>0
and unit_price>0
and order_status ='sales';

DESCRIBE onlineretail;

#MONTHLY SALES
select date_format(invoice_datetime, '%y-%m') as sales_month,
round(sum(total_price),2) as monthly_reveue
from onlineretail
where quantity>0
and unit_price>0
and order_status = 'sales'
group by date_format(invoice_datetime, '%y-%m')
order by sales_month;

#sales by country
select country, round(sum(total_price),2) as country_revenue
from onlineretail
where quantity>0
and unit_price>0
and order_status = 'sales'
group by country
order by country_revenue desc;

#top 10 customers
select customer_id, round(sum(total_price)) as customer_revenue
from onlineretail
where quantity>0
and unit_price>0
and order_status = 'sales'
and customer_id is not null
group by customer_id
order by customer_revenue desc
limit 10;

#top selling products
select description, sum(quantity) as total_quantity_sold
from onlineretail
where quantity>0
and unit_price>0
and order_status = 'sales'
group by description
order by total_quantity_sold desc
limit 10;

select customer_id , count(distinct invoice_no) as total_orders
from onlineretail
where order_status = 'sales'
and quantity >0
and unit_price>0
and customer_id is not null
group by customer_id
order by total_orders desc
limit 10;

#TOP PRODUCT REVENUES
select description, round(sum(total_price),2) as product_revenue
from onlineretail
where order_status='sales'
and quantity>0
and unit_price>0
group by description
order by product_revenue desc
limit 10;

#MONTHLY ORDERS
select date_format(invoice_datetime, '%y-%m') as month,
count(distinct invoice_no) as monthly_orders
from onlineretail
where order_status='sales'
and quantity>0
and unit_price>0
group by month
order by monthly_orders;

#Average_order_value
SELECT round(sum(total_price)/ count(distinct invoice_no),2) as average_order_value
from onlineretail
where order_status='sales'
and quantity>0
and unit_price>0;

#segrigating customers
select customer_id, round(sum(total_price),2) as customer_revenue,
case 
when sum(total_price)<500 then 'LOW'
when sum(total_price)<2000 then 'MEDIUM'
when sum(total_price)<5000 then 'HIGH'
else 'VIP'
end as customer_segment
from onlineretail
where order_status='sales'
and quantity>0
and unit_price>0
and customer_id is not null
group by customer_id
 ;
 
 #Repeat customer ananlysis
 SELECT 
 CASE
 when customer_id>1 then ' repeat customers'
 else 'one time customer'
 end as customer_type,
 count(*) as total_customers
 from (
 select customer_id,
 count(distinct invoice_no) as total_orders
 from onlineretail
where order_status='sales'
and quantity>0
and unit_price>0
and customer_id is not null
group by customer_id)
as customer_summary
group by customer_type;

#AVERAGE ITEMS PER ORDER

select avg(items_per_order) as avg_items_per_order
from(
select  invoice_no,
sum(quantity)as items_per_order
from onlineretail
where order_status='sales'
and quantity>0
and unit_price>0
group by invoice_no) as order_summary;

#sales by days
select day, round(sum(total_price),2) as day_revenue,
count(distinct invoice_no) as total_order
from onlineretail
where order_status='sales'
and quantity>0
and unit_price>0
group by day
order by day_revenue;


select order_status, count(distinct invoice_no) as total_invoices,
round(sum(abs(total_price)),2) as total_value
from onlineretail
group by order_status;
;

#Product performance analysis
SELECT description, round(sum(total_price),2) as description_revenue, sum(quantity) as total_quantity
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by description
order by description_revenue desc;

#Top 10 countries by order volume
select country,  sum(quantity) as total_quantity_sold
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by country
order by total_quantity_sold desc 
limit 10;

#Hourly sales performance
select hour, round(sum(total_price),2) as hour_revenue, sum(quantity) as total_quantity_sold, count(distinct invoice_no) as total_orders
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by hour
order by hour_revenue desc;

#customer purchase behaviour
select customer_id, count(distinct invoice_no) as total_orders,
round(sum(total_price),2) as total_spent,
round( sum(total_price)/ count( distinct invoice_no),2) as avg_order_value,
max(invoice_datetime) as last_purchase_date
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
and customer_id is not null
group by customer_id
order by total_spent desc
limit 20;     

#Monthly customer growth
select date_format(invoice_datetime, '%y-%m') as sales_month,
count(distinct customer_id) as unique_customer,
count(distinct invoice_no) as total_orders
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
and customer_id is not null
group by sales_month
order by sales_month;


# revenue contribution by product
select description,  round(sum(total_price)) as product_revenue,
round(sum(total_price)*100/(select sum(total_price) from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'))as revenue_percentage
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by description
order by product_revenue
limit 10;

#revenue by week of the month
select month(invoice_datetime) as sales_month,
case
when day( invoice_datetime) between 1 and 7 then 'Week 1'
when day( invoice_datetime) between 8 and 14 then 'Week 2'
when day( invoice_datetime) between 15 and 21 then 'Week 3'
else 'week 4'
end as month_week,
round(sum(total_price),2) as week_revenue,
count(distinct invoice_no) as total_orders
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by sales_month, month_week
order by sales_month, month_week;


# customer_ranking by order frequency
select customer_id,
count(distinct invoice_no) as total_orders
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
and customer_id is not null
group by customer_id
order by total_orders desc
limit 10;


# revenue by country 
select country, round(sum(total_price)) as country_revenue,
round(sum(total_price)*100 /(select sum(total_price) from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'),2
) as percentage_revenue
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by country
order by country_revenue desc;

 # monthly revenue growth rate
 with monthly_sales as 
 ( select date_format(invoice_datetime, '%y-%m') as sales_month,
 sum(total_price) as monthly_revenue
 from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by sales_month)
select
sales_month,
round(monthly_revenue,2) as monthly_revenue,
round((monthly_revenue - lag(monthly_revenue) over(order by sales_month))*100/nullif(lag(monthly_revenue) over(order by sales_month),0),2) as growth_percentage
from monthly_sales  
order by sales_month;

#monthly revenue growth rate
with monthly_sales as 
 ( select date_format(invoice_datetime, '%y-%m') as sales_month,
 sum(total_price) as monthly_revenue
 from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by sales_month)
select
sales_month,
round(monthly_revenue,2) as monthly_revenue,
round(sum(monthly_revenue) over(order by sales_month),2) as cumulative_revenue
from monthly_sales
order by sales_month;

#top 5 product by county
with product_sales as (
select description, country,
sum(quantity) as total_quantity,
sum(total_price) as total_revenue
 from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by country, description),
ranked_products as(
select
country, description, total_quantity, total_revenue, dense_rank() over(partition by country 
order by total_revenue desc) as product_rank
from product_sales)
select country,description,total_quantity, round(total_revenue,2) as total_revenue
from ranked_products
where product_rank<= 5
order by country, product_rank;

#customer recency 
select customer_id, max(invoice_datetime), datediff(
(select max(invoice_datetime) from onlineretail), max(invoice_datetime)) as days_since_last_purchase,
count( distinct invoice_no) as total_orders,
round(sum(total_price),2) as total_spent 
from onlineretail
where unit_price>0
and quantity>0
and order_status ='sales'
group by customer_id
order by days_since_last_purchase asc
;

#customer retention
with customer_orders as
( select customer_id, count(distinct invoice_no) as total_orders
from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and customer_id is not null
group by customer_id)
select count(*) as total_customers,
sum(case when total_orders>1 then 1 else 0 end)
as repeat_customers,
round(sum(case when total_orders >1 then 1 else 0 end)*100/count(*),2) as repeat_customer_percentage
from customer_orders;  

#top 10  customer by average values
select customer_id , 
round(sum(total_price),2) as customer_revenue, count( distinct invoice_no) as total_orders,
round(sum(total_price)/ count(distinct invoice_no)) as avg_order_value
from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and customer_id is not null
group by customer_id 
having count(distinct invoice_no)>=2
order by avg_order_value desc
limit 10;

#monthly average order values
select date_format(invoice_datetime, '%y-%m') as sales_month,
count( distinct invoice_no) as total_orders,
round(sum(total_price),2) as monthly_revenue,
round(sum(total_price)/count( distinct invoice_no)) as avg_order_value
from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
group by sales_month
having count(distinct invoice_no) >=2
order by avg_order_value
;



#quarterly sales performance
select year(invoice_datetime) as sales_year,
quarter(invoice_datetime) as sales_quarter,
count(distinct invoice_no) as total_orders,
round(sum(total_price),2) as quarter_sales
from onlineretail
where order_status ='sales'
and unit_price>0
and quantity>0
group by sales_year, sales_quarter
order by sales_year, sales_quarter;

#sales performance by quarter and month
select quarter(invoice_datetime) as quarter_sales,
monthname(invoice_datetime) as month_sales,
count(distinct invoice_no) as total_orders,
round(sum(total_price),2) as total_revenue
from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
group  by quarter_sales, month_sales
order by quarter_sales, month_sales;

# product category performance
 
 select description, count( distinct invoice_no) as order_containing_products,
 sum(quantity) as total_quantity_sold,
 round(sum(total_price),2) as total_revenue
 from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
group by description
order by order_containing_products;


# product price performance

select description, round(avg(unit_price),2) as avg_selling_price
, round(sum(total_price),2) as total_revenue ,
sum(quantity) total_quantity_sold
  from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
group by description 
having total_quantity_sold >= 10
order by avg_selling_price desc
limit 10;


# top products by revenue
select description, round(sum(total_price)/sum(quantity),2) as revenue_per_unit, 
sum(quantity) as total_quantity_sold,
round(sum(total_price),2) as total_revenue
 from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and description is not null
group by description
order by revenue_per_unit desc;

select description, unit_price
from onlineretail
order by unit_price desc;

#searching products by keyword and its revenue
select description , sum(quantity) as total_products_sold
, round(sum(total_price),2) as total_revenue
from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and description like'%heart%'
group by description
order by total_revenue desc;

# products sales performance segmentation
select description, sum(quantity) as total_quantity_sold,
case 
when sum(quantity) >= 500 then 'Best seller'
when sum(quantity) >= 100 then 'Medium seller'
else 'Low seller'
end as product_segmentation
from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and description is not null
group by description
;

 #products with no sales records 
 select description, count(*) as total_records,
 sum(quantity) as total_quantity_sold,
 round(sum(total_price),2) as total_revenue
 from onlineretail
 where description is not null
 group by description
 having sum(case 
 when unit_price>0
and quantity>0 
then 1
else 0
end)=0
order by total_records desc;

select
count(*) as total_rows,
sum( case when quantity is null then 1 else 0 end) as blank_quantity,
sum( case when unit_price is null  then 1 else 0 end) as blank_unit_price
from onlineretail;


# products with the heighest average selling price
 select description, round(sum(total_price),2) as total_revenue,
 round(avg(unitd_price),2) as avg_selling_price,
 sum(quantity) as total_orders_sold
 from onlineretail
 where unit_price>0
 and quantity>0
 and order_status = 'sales'
 group by description 
 order by avg_selling_price desc;
 
 #customer rfm segmentation
 with customer_rfm as(
 select customer_id, datediff((select max(invoice_datetime)
 from onlineretail),
 max(invoice_datetime)) as recency,
 count(distinct invoice_no) as frequency,
 round(sum(total_price),2) as monetary
 from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and customer_id is not null
group by customer_id)
select customer_id, recency, frequency, monetary
from customer_rfm
group by customer_id
order by monetary desc;

#rfm customer segmentation
with customer_rfm as(
 select customer_id, datediff((select max(invoice_datetime)
 from onlineretail),
 max(invoice_datetime)) as recency,
 count(distinct invoice_no) as frequency,
 round(sum(total_price),2) as monetary
 from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and customer_id is not null
group by customer_id)
select customer_id, recency, frequency, monetary,
case
when recency <= 30 and frequency >=5 then 'Loyal customers'
when recency <= 30 then 'Recent customers'
when recency >90 and frequency >=2 then ' At risk customers'
else 'Regular customers' 
end as customer_segment 
from customer_rfm ;

# rfm segment summary
with customer_rfm as(
 select customer_id, datediff((select max(invoice_datetime)
 from onlineretail),
 max(invoice_datetime)) as recency,
 count(distinct invoice_no) as frequency,
 round(sum(total_price),2) as monetary
 from onlineretail
where 
order_status ='sales'
and unit_price>0
and quantity>0
and customer_id is not null
group by customer_id),
segmented_customers as(
select customer_id, recency, frequency, monetary,
case
when recency <= 30 and frequency >=5 then 'Loyal customers'
when recency <= 30 then 'Recent customers'
when recency >90 and frequency >=2 then ' At risk customers'
else 'Regular customers' 
end as customer_segment
from customer_rfm )
select customer_segment, count(*) as total_customers,
sum(monetary) as total_revenue,
avg(monetary) as avg_revenue
from segmented_customers
group by customer_segment
order by total_revenue desc;

#KPI Summary
select 
round(sum(total_price),2) as total_revenue,
count(distinct invoice_no) as total_orders,
count( distinct customer_id) as total_customers,
sum(quantity) as total_order_sold,
round(sum(total_price)/count(distinct invoice_no)) as avg_order_value,
round(sum(total_price)/ count(distinct customer_id)) as revenue_per_customer
from onlineretail 
where order_status = 'sales'
and quantity>0
and unit_price>0;

#SQL View
create or replace view sales_summary as
select invoice_no, 
stock_id, 
description, 
quantity, 
invoice_datetime,
unit_price,
customer_id,
country,
total_price
from onlineretail 
where order_status ='sales'
and quantity>0
and unit_price>0;

select*
from sales_summary;
