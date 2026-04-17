CREATE DATABASE shopmanager;
USE shopmanager;

CREATE TABLE Categories (
	category_id int auto_increment primary key,
    category_name varchar(50) not null
);

CREATE TABLE Products (
    product_id int auto_increment primary key,
	product_name varchar(50) not null ,
	price decimal (18,2) check (price>0),
	stock int check(stock>0),
	category_id int
);
INSERT INTO Products(product_id,product_name,price,stock,category_id)
VALUE
	(1,'iPhone 15', '25000000','10',1),
    (2,'Samsung S23','20000000',5,1),
    (3,' Áo sơ mi nam ''500000''50',2 ),
	(4,' Giày thể thao','1200000','20',2);
     
UPDATE Products
	SET price = 26000000
    WHERE	product_name='iphone 15';
update Products
	set stock=stock='10';
DELETE FROM Products
	WHERE product_id = '4';
DELETE FROM Products
	WHERE price < 1000000 ;
    
    