create table products(
    product_id integer primary key,
    product_name text ,
    price decimal(10,2) not null,
    quantity integer
    );
insert into products(product_name, price,quantity)
values
  ('Laptop', 999.99, 10),
  ('Tablet', 299.99, 15),
   ('Smartphone', 499.99, 25),
   ('Headphones', 89.99, 50),
    ('Smartwatch', 199.99, 30);

SELECT * FROM products;
select * from products order by price desc;
select product_name, price from products where quantity > 20;
update products set price = price * 10 where product_name = 'Laptop';
select * from products;
select * from products limit 2;
select sum(quantity) as total_quantity from products;
select avg(price) as average_price from products;
select count(price) as price_count from products;
update products set quantity = quantity - 5 where product_name = 'Smartphone';
delete from products where product_name = 'Headphones';
select * from products;
explain select * from products;