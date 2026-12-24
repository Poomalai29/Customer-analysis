-- Data collection (Understanding the dataset):
show databases;
use project_customer_segmentation;
show tables;

-- Data profiling: 
describe customer; -- (checking column & data type)

select count(*) from customer; -- (checking total count)
select * from customer limit 10;
select distinct shopping_mall from customer;

select sum(invoice_no is null) as null_invoice, 
sum(customer_id is null) as null_id,
sum(gender is null) as null_gender,
sum(age is null) as null_age,
sum(category is null) as category,
sum(quantity is null) as null_quantity,
sum(payment_method is null) as null_payment,
sum(invoice_date is null) as null_invoice_date,
sum(shopping_mall is null) as null_shoppingmall
from customer; -- (checking null values)

select customer_id,count(*) as total_customer from customer
group by customer_id having total_customer>1; -- (checking duplicate values)

select * from customer where trim(customer_id)=''
or  trim(gender)=''
or  trim(age)=''
or  trim(category)=''
or  trim(quantity)=''
or  trim(price)=''
or  trim(payment_method)=''
or  trim(invoice_date)=''
or  trim(shopping_mall)=''; -- (checking blank values and spaces)

select count( distinct invoice_no) as unique_no,
count( distinct customer_id) as unique_customer_id,
count( distinct gender) as unique_gender,
count( distinct age) as unique_age,
count( distinct category) as unique_category,
count( distinct quantity) as unique_quantity,
count( distinct price) as unique_price,
count( distinct payment_method) as unique_method,
count( distinct invoice_date) as unique_indate,
count( distinct shopping_mall) as unique_mall from customer;  -- (checking unique values count)

select distinct gender from customer;
select distinct category from customer;
select distinct payment_method from customer;
select distinct shopping_mall from customer; 
select distinct age from customer order by age;
select distinct quantity from customer order by quantity;
select distinct price from customer order by price;
select distinct invoice_date from customer order by invoice_date; -- (checking distict values) 

select * from customer where invoice_no <> trim(invoice_no)
or customer_id <> trim(customer_id) 
or gender <> trim(gender)
or age <> trim(age)
or category <> trim(category)
or quantity <> trim(quantity)
or price <> trim(price)
or payment_method <> trim(payment_method)
or invoice_date <> trim(invoice_date)
or shopping_mall <> trim(shopping_mall);  -- (checking leading and trailing space)

select invoice_no from customer limit 10;
select invoice_no from customer where invoice_no not regexp '^I[0-9]{6}$'; -- (checking invoice_no - incorrect format)

select customer_id from customer limit 10;
select customer_id from customer where customer_id not regexp '^C[0-9]{6}$'; -- (checking customer_id - incoorect format)
select customer_id from customer where customer_id regexp '[^C0-9]';  -- (checking customer_id - special characters)

select gender,count(*) from customer group by gender order by gender;
select distinct gender from customer
where gender regexp '[^A-Za-z ]';  -- (checking gender - special characters)
select distinct gender from customer
where gender not in ('Female', 'Male'); -- checking gender - invalid values)

select distinct age, count(*) from customer group by age order by age;
select max(age),min(age) from customer;  -- (checking age - max & min)
select age from customer where age<=0 or age>100;

select distinct quantity from customer group by quantity order by quantity;
select max(quantity),min(quantity) from customer;  -- (checking quantity - max & min)
select * from customer where quantity<=0;

select category,count(*) from customer group by category order by category;  -- (checking category)
select distinct category from  customer
where category not in ('Books','Clothing','Cosmetics','Food & Beverage',
'Shoes','Souvenir','Technology','Toys');

select min(price) as min_price,max(price) as max_price from customer; -- (checking price - min & max)
select * from customer where price<=0;
select  category,min(price) as min_price,max(price) as max_price,avg(price) as avg_price
from customer group by category order by max_price desc;
select price, COUNT(*) as total from customer
group by price order by price;
WITH price_rank AS (
    SELECT
        category,
        price,
        CUME_DIST() OVER (
            PARTITION BY category
            ORDER BY price
        ) AS percentile_rank
    FROM customer
)
SELECT
    category,
    MIN(CASE WHEN percentile_rank >= 0.25
        THEN price END) AS Q1,
    MIN(CASE WHEN percentile_rank >= 0.75
        THEN price END) AS Q3
FROM price_rank
GROUP BY category;                                       -- (checking outlier using IQR method - Q1 & Q3 for all 8 category)
select * from customer where category = 'Shoes'
and (price < -600.17 or price > 4201.19);                -- (outlier check for shoes)
select * from customer where category = 'Technology'
and (price < -1050 or price > 7350);                   -- ( outlier check for technology)

select distinct invoice_date from customer
where invoice_date not regexp '^[0-9]{2}-[0-9]{2}-[0-9]{4}$';      -- invoice date (checking incorrect datwe format)
select invoice_date from customer
where str_to_date(invoice_date, '%d-%m-%Y') is null;               -- (checking invalid date)
select min(str_to_date(invoice_date, '%d-%m-%Y')) as earliest_date,
max(str_to_date(invoice_date, '%d-%m-%Y')) as latest_date
from customer;                                                      -- (checking earliest & latest date)
select invoice_date from customer
where str_to_date(invoice_date, '%d-%m-%Y') < '2021-01-01'
   or str_to_date(invoice_date, '%d-%m-%Y') > '2023-12-31';         -- ( checking dates out of range)
   
select distinct payment_method from customer
where payment_method not in ('Cash','Debit Card','Credit Card');   -- (checking payment_method - spelling)
select distinct payment_method from customer
where binary payment_method not in ('Cash','Debit Card','Credit Card');    -- (checking case)
select distinct payment_method from customer
where payment_method regexp '[^A-Za-z ]';                                  -- (checking sp.character)

select distinct shopping_mall from customer
where shopping_mall not in ('Emaar Square Mall','Viaport Outlet','Mall of Istanbul',
'Metrocity','Zorlu Center','Kanyon','Forum Istanbul','Metropol AVM','Cevahir AVM','Istinye Park');  -- (checking shopping mall- invalid mall names)
select distinct shopping_mall from  customer
where binary shopping_mall not in ('Emaar Square Mall','Viaport Outlet','Mall of Istanbul','Metrocity',
'Zorlu Center','Kanyon','Forum Istanbul','Metropol AVM','Cevahir AVM','Istinye Park');            -- (checking inconsistent captalisatioon )
select distinct shopping_mall from customer
where shopping_mall regexp '[^A-Za-z ]';                          -- (checking sp.characters)

select count(*) as total_count from customer;
select * from customer;
