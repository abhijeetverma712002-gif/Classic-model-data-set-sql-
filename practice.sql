create database classic_models;
use classic_models;
show tables;
select * from customers;

select customerName , country
from customers;

select * from  products;

select distinct country
from customers;

select customerName 
from customers
where country = 'USA';

select * from customers
where creditlimit>5000;

select firstName
from employees
order by firstName ;

select * 
from customers
order by creditLimit desc
limit 10;

select distinct status
from orders;

select count(distinct customerNumber) as to_cou
from customers
where country = 'France';

select count(distinct productCode)
from products;

select max(creditLimit)
from customers;

select avg(MSRP)
from products;

select * from products;

select productName ,quantityInStock
from products
where quantityInStock= (select max(quantityInStock) from products);

select count(customerNumber),country
from customers
group by country;

select count(orderNumber),status
from orders
group by status;

select round(avg(creditLimit),2)as avg_credit , country
from customers
group by country;

select count(customerNumber)
from payments
group by customerNumber;

select sum(amount) as tatal_amount ,customerNumber
from payments
group by customerNumber;

select c.customerName , p.amount
from payments as p , customers as c
where c.customerNumber = p.customerNumber
order by p.amount desc
limit 10;

select count(amount) as amount_count,month(paymentDate) as month
from payments
group by month(paymentDate)
order by month;

select sum(amount) as amount_sum,year(paymentDate) as year
from payments
group by year(paymentDate);

select customerName , sum(amount)
from customers c
join payments p on c.customerNumber = p.customerNumber
group by customerName;

select customerName , count(orderNumber)
from customers c
join orders o on c.customerNumber = o.customerNumber
group by customerName;


select customerName ,status
from customers c
join orders o on c.customerNumber = o.customerNumber;

select customerName , firstName
from customers c
inner join employees e on c.salesRepEmployeeNumber = e.employeeNumber;


select city ,firstName 
from employees e
left join offices o on e.officeCode = o.officeCode;

select customerName,country,amount
from customers c
left join payments p on c.customerNumber = p.customerNumber;

select orderNumber, productName
from order_details o
left join products p on o.productCode = p.productCode;

select productName,sum(quantityOrdered)
from order_details o
left join products p on o.productCode = p.productCode
group by productName;


select productName,count(orderNumber)
from order_details o
left join products p on o.productCode = p.productCode
group by productName;

select customerName , count(orderNumber) as total_order
from customers c
left join orders o on c.customerNumber  = o.customerNumber
group by customerName;

select firstName , count(customerNumber) as numberOfCustomers
from employees e
left join customers c on e.employeeNumber = c.salesRepEmployeeNumber
group by firstName;


select city , count(employeeNumber) as emp_count
from offices o
left join  employees e on o.officeCode  = e.officeCode
group by city;


select customerName , max(paymentDate)
from customers c
left join payments p on c.customerNumber =p.customerNumber
group by customerName ;


select customerName ,sum(amount) as revenue
from payments p
join customers c on p.customerNumber = c.customerNumber
group by customerName
order by revenue desc 
limit 10;

select p.productName ,sum(quantityOrdered) as total_sold
from order_details o
join products p on o.productCode = p.productCode
group by productName
order by total_sold desc
limit 10;

select p.productName ,sum(quantityOrdered*o.priceEach) as total_revenue
from order_details o
join products p on o.productCode = p.productCode
group by productName
order by total_revenue desc
limit 10;

select p.productline ,sum(quantityOrdered*o.priceEach) as total_revenue
from order_details o
join products p on o.productCode = p.productCode
group by productline
order by total_revenue desc
limit 10;

select country, sum(quantityOrdered*priceEach) as total_revenue
from
(select c.customerNumber , o.orderNumber , c.country
from customers c
left join orders o on c.customerNumber = o.customerNumber) as customer_orders
left join order_details od
ON customer_orders.orderNumber = od.orderNumber
group by country;

SELECT
    c.customerName,
    SUM(customer_orders.total_revenue) AS customer_revenue
FROM
(
    SELECT
        o.customerNumber,
        o.orderNumber,
        SUM(od.quantityOrdered * od.priceEach) AS total_revenue
    FROM orders o
    JOIN order_details od
        ON o.orderNumber = od.orderNumber
    GROUP BY
        o.customerNumber,
        o.orderNumber
) AS customer_orders
JOIN customers c
    ON customer_orders.customerNumber = c.customerNumber
GROUP BY
    c.customerName
ORDER BY
    customer_revenue DESC;
