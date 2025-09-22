create database project;
select * from project.customers;
select * from project.order_details;
select * from project.orders;
select * from project.products;
select * from project.reviews;
select * from project.suppliers;

delete from project.products where productid='d79d1b95-ecdf-4810-aea0-45e9bd10627d';

set sql_safe_updates=0;

d79d1b95-ecdf-4810-aea0-45e9bd10627d


alter table products add primary key(productid);

#Task 3
select * from project.products
where category="fruits";

#Task 3
select  distinct Name,city from project.customers;

#Task 4
Use Project;
Create table project.Customer_Table(
CustomerID Varchar (50) Primary key,
Age INT Not null  check (age >18),
Name varchar (50) unique key);
select * from project.Customer_Table;

#Task5
insert into project.products (ProductID,ProductName,Category,SubCategory,PricePerUnit,StockQuantity,SupplierID)values
("d79d1b95-ecdf-4810-aea0-45e9bd10627d","Rule","Snacks","Sub-Fruits",203,300,"0658c953-98c4-4d00-bf29-4fbfe4aca4cd"),
("d79d1b95-ecdf-4810-aea0-45e9bd10627e","We","Fruits","Sub-bakery",411,123,"0658c953-98c4-4d00-bf29-4fbfe4aca4ce"),
("d79d1b95-ecdf-4810-aea0-45e9bd10627ef","Door","Diary","Sub-veg",143,143,"0658c953-98c4-4d00-bf29-4fbfe4aca4cfg");

#Task6
update project.products
set stockQuantity =300
where ProductID="ffae20c3-cc92-4953-a2ea-711fbe9b70e5";

set sql_safe_updates=0;

#Task 7
Delete from project.suppliers
where city="New James";

#Task 8
alter table project.reviews
 add check( Rating between "1" and "5");

#Task 8
alter table project.customers
modify PrimeMember varchar (50)  default "NO";

#Task 9
select * from project.orders
where OrderDate >"2024-01-01";

select * ,(Quantity*UnitPrice) as sales ,
rank()over ( partition by productid order by (Quantity*UnitPrice)desc) as grade
from project.order_details;
use project;
select productid,avg(rating) as avg_rating
from project.reviews 
group by productid
having  avg(rating)>4;

#Task 10
select a.name,sum(orderamount+deliveryfee) as amnt_spent
from customers as a
inner join orders as b
on a.customerid=b.customerid
group by a.customerid;

select a.name,sum(orderamount+deliveryfee) as amnt_spent,
Rank () over(order by sum(orderamount+deliveryfee)desc)as amnt_spent
from customers as a
inner join orders as b
on a.customerid=b.customerid
group by a.name ;

select *,(orderamount+deliveryfee) as spent from project.orders
where (orderamount+deliveryfee)>5000;


#Task 11
select a.orderid,a.productid,((quantity*unitprice)-Discount) as revenue
from order_details as a
inner join orders as b
on a.orderid=b.orderid;

select orderid,orderdate,customerid from orders
where orderdate="2025-01-01";

select supplierid,stockquantity from project.products
where StockQuantity>0;


#Task12
create table project.categories(
categoryid varchar(50) primary key,
productname varchar(50),
subcategory varchar (50));

#Task 13
select productname,revenue from
(select b.productname,sum((quantity*unitprice)-Discount) as revenue
from order_details as a
inner join products as b
on a.productid=b.productid
group by b.productid,b.productname
order by revenue desc limit 3)
as top3;
use project;

select customerid,name from customers
where customerid not in (select distinct customerid from orders);


#Task 14
select city,count(primemember) from customers
group by city;

select  b.category,count(a.orderid) 
from order_details as a
inner join products as b
on a.productid=b.productid
group by b.category
order by count(a.orderid)desc
limit 3;