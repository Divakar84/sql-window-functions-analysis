create database superstore_db;

use  superstore_db;
create table orders(
order_id text,
order_date date,
customer_id text,
customer_name text,
region text,
category text,
product_name text,
sales numeric
);

select customer_id, customer_name, region,
 sum(sales) as total_sales,
 row_number() over(
  partition by region
  order by sum(sales) desc
 ) as row_num
 from orders1
 group by customer_id, customer_name, region;
 
 
 -- rank vs dense_rank
 
 select customer_id, customer_name, region,
  sum(sales) as total_sales,
  rank() over(
   partition by region
   order by sum(sales) desc
  ) as rank_sales,
  dense_rank() over(
   partition by region
   order by sum(sales) desc
  )as dense_rank_sales
from orders1
group by customer_id, customer_name, region;

-- running total of sales

select order_date, sales, sum(sales) over(
		order by order_date
        ) as running_total_sales
from orders1
order by order_date;


-- month over month growth using LAG function

with monthly_sales as(
      select
            year(order_date) as year,
            month(order_date) as month,
            sum(sales) as total_sales
	   from orders1
       group by year(order_date), month(order_date)
)
select
      year, month, total_sales,
      lag(total_sales) over (order by year, month) as previous_month_sales,
      round(
		  (total_sales - lag(total_sales) over (order by year, month)) /
          lag(total_sales) over (order by year, month) * 100,2
	  ) as mom_growth_percent
from monthly_sales;


-- top 3 products per category

with product_sales as(
     select
           category, product_name, sum(sales) as total_sales,
           dense_rank() over(
                  partition by category
                  order by sum(sales) desc
			) as rank_in_category
	  from orders1
      group by category, product_name
)
select
      category, product_name, total_sales, rank_in_category
from product_sales
where rank_in_category <= 3
order by category, rank_in_category;
 
 
 
 select customer_id, customer_name, region, sum(sales) as total_sales
 from orders1
 group by customer_id, customer_name, region;
 
 


