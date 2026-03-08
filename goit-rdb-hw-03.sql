-------------------------
select 
	* 
from products;

-------------------------
select 
	name as shipper_name, 
	phone 
from shippers;

-------------------------
select 
	avg(price) as avg_price, 
	max(price) as max_price, 
	min(price) as min_price 
from products;

-------------------------
select distinct 
	category_id, 
	price 
from 
	products 
order by 
	price desc 
limit 10;

-------------------------
select 
	count(id) as products_count 
from 
	products 
where 
	price between 20 and 100;

-------------------------
select 
	suppliers.name as supplier_name, 
	count(price) as products_count, 
	avg(price) as avg_price 
from 
	products 
join suppliers 
	on products.supplier_id = suppliers.id 
group by suppliers.name;