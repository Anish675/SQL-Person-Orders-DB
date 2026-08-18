Retrieve the number of customers grouped by phone prefix.[IMP]
      SELECT SUBSTRING(phone, 1, 2) AS phone_prefix, COUNT(CustomerID) AS Customer_Count
      FROM Customer
      GROUP BY phone_prefix; 
----------------------------------------------------------------------------
Calculate each city’s sales as a percentage of total sales.
select c.city ,
Round(Sum(o.totalamount)* 100.0 / (select Sum(totalamount) from orders),2) as name 
from orders o
inner join  Customer c ON c.CustomerID = o.CustomerID 
GROUP BY c.City;  
---------------------------------------------------------------------------- 
SELECT state, SUM(spend_amount) AS total_spend
FROM person_info
GROUP BY ROLLUP(state); 

SELECT state, city, SUM(spend_amount) AS total_spend
FROM person_info
GROUP BY CUBE(state, city);

---------------------------------------------------------------------------- 
select category,avg(amount) 
from orders 
group by category 
having avg(amount) > 5000 


select state, Sum(spend_amount)
FROM person_info 
group by state  


--BASIC QURIES --- 
---SYNTAX 
--SELECT * FROM TABLENAME -  IT WILL GIVE ALL DATA AND COLUMN RELATED TO THAT TABLE  
--SELECT  COLUMNNAME1,COLUMNNAME2,COLUMNNAME3 FROM TABLE -- IT WILL GIVE ONLY SELECTED COLUMNS ONLY 
--SELECT COLUMNAME1,COLUMNAME2 FROM TABLE WHERE -- CONDTIONS[RELATED TO COLUMN OR LIKE/BETWEEN/NOT BETWEEN]


select * from customer ;  

SELECT CITY FROM CUSTOMER

select * from customer 
order by joindate DESC

select firstname,lastname, amount from customer ; 

select firstname,lastname, amount from customer where amount > 15000 OR firstname like  'V%' 
select firstname, lastname,amount  from customer where amount > 10000 AND firstname like 'V%'

select firstname, lastname, amount  
from customer where amount between 15000 and 18000
order by amount DESC -- Default it is ASC
LIMIT 2  


select  firstname, lastname,email from customer where city in ('indore','Jaipur','Delhi')
---- 
select * from customer where city = 'Surat'
select * from customer where joindate > '2025-01-01'
select * from customer where joindate BETWEEN '2025-01-01' AND '2022-01-01'


SELECT * FROM CUSTOMER WHERE FIRSTNAME LIKE 'a%' AND CUSTOMERID BETWEEN 5 AND 15
== 
select Concat(firstname,' ',lastname) from customer  

select upper(city) from customer; 

SELECT FirstName, LastName, AGE(BirthDate) AS ExactAge
FROM Customer; 

= select * from person_info where area ='Andheri'  

= drop index city_index; 

-- List all indexes for person_info
SELECT indexname, indexdef
FROM pg_indexes
WHERE tablename = 'person_info'; 
========================== 
**VIEWS : 

= drop view viewname -- syntax 
= alter view order_details rename to customer_orders_details 

= create view order_summary as Select * from orders where order_amount > 1200

= create view order_details as  
  select p.firstname,p.lastname,p.city,o.category,o.amount,o.order_amount 
  from person_info p 
  INNER JOIN orders o 
  on p.person_id = o.person_id 


Show total spend per order including unmatched customers  

SELECT c.FirstName, c.LastName, o.OrderID,
       ROUND(SUM(o.TotalAmount), 2) AS TotalSpend
FROM Customer c
RIGHT JOIN Orders o 
       ON c.CustomerID = o.CustomerID
GROUP BY c.FirstName, c.LastName, o.OrderID; 


SELECT a.firstname AS person1, b.firstname AS person2, a.state
FROM person_info a
JOIN person_info b
ON a.state = b.state
AND a.person_id <> b.person_id 
WHERE a.state = 'Maharashtra'; 

select concat(a.firstname,' ',a.lastname) as person1,concat(b.firstname,' ',b.lastname) as person2, a.spend_amount 
FROM person_info a 
JOIN person_info b 
ON a.spend_amount = b.spend_amount 
AND a.person_id <> b.person_id 
WHERE a.spend_amount > 2000

SELECT a.firstname AS person1, b.firstname AS person2, a.state
FROM person_info a
JOIN person_info b
ON a.state = b.state
AND a.person_id <> b.person_id 
WHERE a.state = 'Maharashtra'; 

select concat(a.firstname,' ',a.lastname) as person1,concat(b.firstname,' ',b.lastname) as person2, a.spend_amount 
FROM person_info a 
JOIN person_info b 
ON a.spend_amount = b.spend_amount 
AND a.person_id <> b.person_id 
WHERE a.spend_amount > 2000 
AND a.city = 'Pune' 

select p.firstname,p.lastname,p.city,o.category,o.product_name,o.status 
From person_info p 
INNER JOIN orders o 
on p.person_id = o.person_id  


select p.firstname,p.lastname,p.city,o.category,o.product_name,o.status 
FROM person_info p 
INNER JOIN orders o 
ON p.person_id = o.person_id 
Where o.status = 'delivered' 


select p.firstname as firstname , p.lastname as lastname,p.city as City, p.state as State, 
       o.category as Category, o.product_name as Product_name,o.order_date as Order_date 
FROM person_info p 
LEFT JOIN orders o 
ON p.person_id = o.person_id 
AND o.order_date >= CURRENT_DATE - INTERVAL '30 days'; 



select TO_CHAR(ROUND(sum(amount),2),'FM9,99,999')  from orders where type_of_payment = 'debitcard'

select to_char(avg(amount),'FM9,99,999') as Average_amount,order_date  
FROM ORDERS 
WHERE order_date between '2026-01-01' and '2026-06-30'
group by order_date

select p.firstname,p.lastname,p.city,p.state,sum(o.amount), 
       o.product_name,o.category,o.status   
from person_info p 
inner join orders o 
on p.person_id = o.person_id 
group by p.firstname,p.lastname,p.city,p.state,o.product_name,o.category,o.status,o.amount
having o.amount > 19000
order by o.amount 
limit 5 ;  

select p.firstname,p.lastname,p.city,p.state, 
       o.product_name,o.category,o.status,o.order_date 

from person_info p 
right join orders o 
on p.person_id = o.person_id 
AND o.order_date >= current_date - INTERVAL '7 days'

select concat(p.firstname, ' ',p.lastname) as Full_Name,p.city,p.state, 
       o.product_name,o.category,o.order_amount 
from person_info p 
left join orders o 
on p.person_id = o.person_id 
Where o.order_amount > 29000 and o.city like 'H%'

select concat(p.firstname,' ',p.lastname) AS full_name,p.city,p.state, 
       o.product_name,o.amount,o.order_amount 
FROM person_info p 
INNER JOIN orders o 
ON p.person_id = o.person_id 
WHERE o.amount > 28000 
ORDER BY o.amount DESC 

select sum(spend_amount) from person_info; 
== 
select city, sum(spend_amount)  
from person_info 
group by city 
== 
select city,sum(spend_amount) 
from person_info 
group by city 
having sum(spend_amount)>5000 
== 
select city,state,to_char(avg(spend_amount),'FM9,99,999') as average_spend_amount  
from person_info  
where spend_amount>1000
group by city,state 
having avg(spend_amount)>2000 
== 
select concat(p.firstname,'',p.lastname),p.city,p.area, to_char(avg(p.spend_amount),'FM9,99,999') AS average_spend_amount, 
       o.category,o.product_name,o.status 
FROM person_info p 
INNER JOIN orders o 
ON o.person_id = o.person_id  
Where o.status = 'delivered'
group by p.firstname,p.lastname,p.city,p.area,o.category,o.product_name,o.status 


select to_char(sum(spend_amount),'FM9,99,999') from person_info; 

select city, to_char(avg(spend_amount),'FM9,99,999') AS Average_Amount  
From person_info
group by city 

select state,to_char(Sum(spend_amount),'FM9,99,999') 
From person_info 
group by state 

select category,status,to_char(Sum(order_amount),'FM9,99,999') as Total_amount 
from orders 
group by category,status 

select min(order_amount) 
from orders   

select category, to_char(min(order_amount),'FM9,99,999') AS minimum_amount 
from orders 
where order_amount > 70 
group by category







