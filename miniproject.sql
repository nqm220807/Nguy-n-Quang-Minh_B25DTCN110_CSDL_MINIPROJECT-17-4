create database Shop_manager;
use Shop_manager;

create table Categories (
	category_id int primary key auto_increment,
	category_name varchar(10)
);

create table Products (
	product_id int primary key auto_increment,
	product_name varchar (100),
	price decimal (10,2) check (price>0),
	stock int,
	category_id int,
    foreign key (category_id) references Categories (category_id)
);

insert into Categories (category_name)
values ('Điện tử'),('Thời trang');

INSERT INTO Products (product_name, price, stock, category_id)
VALUES 
('iPhone 15', 25000000, 10, 1),
('Samsung S23', 20000000, 5, 1),
('Áo sơ mi nam', 500000, 50, 2),
('Giày thể thao', 1200000, 20, 2);
 update Products
  set price = 26000000 where product_name = 'iphone15';
  
  update Products 
  set stock = stock + 10 where category_id = '1';
  
DELETE FROM Product
WHERE product_id = 4;

DELETE FROM Product
WHERE price < 1000000;
  
  
  
  
  
  

