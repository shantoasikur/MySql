create database Sales_project;

use  Sales_project;

ALTER TABLE calendar
CHANGE COLUMN `ï»¿date` `date` TEXT;

set sql_safe_updates=0;

-- change datatype for calender table

update calendar
set date= str_to_date(date,'%m/%d/%Y');

alter table calendar
modify column date Date;

-- change datatype for  customer table

update customer
set BirthDate = str_to_date(BirthDate,'%m/%d/%Y');

alter table customer
modify column BirthDate Date;


-- change datatype for  return table

update returns_data
set ReturnDate = str_to_date(ReturnDate,'%m/%d/%Y');

alter table returns_data
modify column ReturnDate Date;

-- change datatype for  fact table

update fact_sales_data
set OrderDate = str_to_date(OrderDate,'%m/%d/%Y');

alter table fact_sales_data
modify column OrderDate Date;


update fact_sales_data
set StockDate = str_to_date(StockDate,'%m/%d/%Y');

alter table fact_sales_data
modify column StockDate Date;

-- retrive all sales record

select * from fact_sales_data;


-- get all distinct product name

select distinct ProductName from product;

-- find all order in specific date

select * from fact_sales_data
where OrderDate='2020-01-01';

-- retrive all customers from specific city

select* from territory
where Region='Canada';

-- find customer with specific occupation
select* from customer
where Occupation='Professional';

-- count total number of products

select count(*) as total_count
from product;

-- find total number of order

select count(distinct OrderNumber) as total_order
from fact_sales_data;

-- show products price more than 50

select * from product
where ProductPrice>50;

-- find customer who earn more than 75000 annually

select * from customer
where AnnualIncome>75000;

-- show customer born before 1980
select * from customer
where BirthDate < '1980-01-01';

-- find the oldest customer

select * from customer 
order by BirthDate asc
limit 1;


-- get the most recent sales order

select * from fact_sales_data
order by OrderDate desc
limit 1;

-- find the highest price product

select * from product
order by ProductPrice desc 
limit 1;

-- find the number of product in each catagory

select pc.CategoryName,
       count(p.ProductKey) as total_number_of_product
       from product as p
join  product_subcategories as ps on p.ProductSubcategoryKey=ps.ProductSubcategoryKey
join  `product categories`as pc on ps.ProductCategoryKey=pc.ProductCategoryKey
group by  pc.CategoryName
order by  total_number_of_product desc;


-- get all products with their catagory

select p.ProductName,
       pc.CategoryName
       from product as p
join  product_subcategories as ps on p.ProductSubcategoryKey=ps.ProductSubcategoryKey
join  `product categories`as pc on ps.ProductCategoryKey=pc.ProductCategoryKey;
       
-- show total sales revenue per region

select t.Region,
       round(sum(s.OrderQuantity*p.ProductPrice), 1) as total_revenue
	   from fact_sales_data as s
join  product as p on s.ProductKey=p.ProductKey
join   territory as t on s.TerritoryKey=t.SalesTerritoryKey
group by t.Region;

-- find total sales product per product


select p.ProductName,
sum(s.OrderQuantity) as total_quantity
from fact_sales_data as s
join Product as p on s.ProductKey=p.ProductKey
group by p.ProductName
order by total_quantity desc;


-- get total revenue per product catagory

select pc.CategoryName,
sum(s.OrderQuantity * p.ProductPrice) as total_revenue
from fact_sales_data as s
join product as p on s.ProductKey=p.ProductKey
join  product_subcategories as ps on p.ProductSubcategoryKey=ps.ProductSubcategoryKey
join  `product categories`as pc on ps.ProductCategoryKey=pc.ProductCategoryKey
group by pc.CategoryName
order by total_revenue desc;



-- find customer who spent the most

 
select c.Full_name,
sum(s.OrderQuantity) as total_purchase
from fact_sales_data as s
join customer as c on s.CustomerKey=c.CustomerKey
group by c.Full_name
order by total_purchase desc;



-- get total order by region 

select t.Region,
count(s.OrderNumber) as total_order
from fact_sales_data as s
join territory as t on s.TerritoryKey=t.SalesTerritoryKey
group by t.Region
order by total_order;



-- find products that have been returned 
select p.ProductName,
sum(r.ReturnQuantity) as total_return
from product as p
join returns_data as r on p.ProductKey=r.ProductKey
group by p.ProductName
order by  total_return desc;





    
       
	   


