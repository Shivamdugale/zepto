drop table if exists zepto;
create table zepto(
    product_id serial PRIMARY KEY,
    category VARCHAR(150),
    name VARCHAR(255) NOT NULL,
    mrp numeric (10,2),
    discountPercent numeric (5,2),
    availableQuantity INT,
    discountedSellingPrice numeric (10,2),
    weightInGms INT,
    outOfStock BOOLEAN DEFAULT FALSE,
    quantity INT
);
-- data exploration
select * from zepto;
-- count of rows
select count(*) from zepto;
--sample data
select * from zepto
limit 15;

--Null values check

select * from zepto
where name is null
or
category is null
or
mrp is null
or
discountpercent is null
or
availablequantity is null
or
discountedsellingprice is null
or
weightingms is null
or
outofstock is null
or
quantity is null;

-- differnent product category

select distinct category
from zepto
order by category;

-- product in stock vs out of stock
select distinct count(product_id)
from zepto
group by outofstock;
 
--product names present multiple times

select name,count(product_id) as "no. of product"
from zepto
group by name
having count(product_id)> 1
order by count(product_id) desc;

--data cleaning

--products with price = 0

select * from zepto
where mrp = 0 or discountedsellingprice = 0

delete from zepto
where mrp = 0;

-- convert paise to rupees
update zepto
set mrp = mrp / 100.0,discountedsellingprice = discountedsellingprice / 100.0;

select mrp , discountedsellingprice from zepto;

--data analysis

-- Q1. Find the top 10 best-value products based on the discount percentage.
select name ,mrp ,  discountPercent  from zepto
order by  discountPercent desc
limit 10;

--Q2.What are the Products with High MRP but Out of Stock
select name ,mrp from zepto
where outofstock = true and mrp > 300
order by mrp desc;

--Q3.Calculate Estimated Revenue for each category

select category,sum(discountedSellingPrice * availableQuantity) as Estimated_Revenue
from zepto
group by category
order by Estimated_Revenue;

-- Q4. Find all products where MRP is greater than ₹500 and discount is less than 10%.

select distinct name,mrp,discountPercent from zepto
where mrp > 500 and discountPercent < 10
order by mrp desc , discountPercent desc;

-- Q5. Identify the top 5 categories offering the highest average discount percentage.

select distinct category,avg(discountPercent) as highest_average  from zepto
group by category
order by avg(discountPercent) desc
limit 5;

--Q6. Find the price per gram for products above 100g and sort by best value.
select name,discountedsellingprice, weightingms,
round(discountedsellingprice/weightingms) as price_per_gram  
from zepto
where weightInGms >= 100
order by price_per_gram desc;

--Q7.Group the products into categories like Low, Medium, Bulk.
select name,category,weightingms, 
case when weightingms < 1000 then 'low' 
	 when weightingms < 5000 then 'medium'
	else 'bulk'
end as level_of_weight
from zepto;


--Q8.What is the Total Inventory Weight Per Category 
select category ,sum(weightingms * availableQuantity) as Weight_Per_Category  from zepto
group by category
order by Weight_Per_Category desc;
