create database demo;

use demo;

create table products (
	id int unique not null primary key,
    productcode varchar(50) ,
    productname varchar(255) ,
    productprice int ,
    productamount int,
	productdescription text,
    productstatus tinyint    
);
INSERT INTO products 
(id, productcode, productname, productprice, productamount, productdescription, productstatus)
VALUES
(1, 'P001', 'iPhone 15', 25000000, 10, 'Apple smartphone 128GB', 1),
(2, 'P002', 'Samsung Galaxy S23', 22000000, 15, 'Samsung flagship phone', 1),
(3, 'P003', 'Xiaomi 13', 15000000, 20, 'Xiaomi high performance phone', 1),
(4, 'P004', 'MacBook Air M2', 32000000, 5, 'Apple laptop M2 chip', 1),
(5, 'P005', 'Dell XPS 13', 28000000, 7, 'Dell ultrabook laptop', 1),
(6, 'P006', 'iPad Pro 11', 24000000, 8, 'Apple tablet 11 inch', 1),
(7, 'P007', 'AirPods Pro', 6000000, 25, 'Apple wireless earbuds', 1),
(8, 'P008', 'Logitech MX Master 3', 2500000, 30, 'Wireless mouse for office', 1),
(9, 'P009', 'Mechanical Keyboard K8', 1800000, 18, 'RGB mechanical keyboard', 0),
(10, 'P010', 'Sony WH-1000XM5', 9000000, 12, 'Noise cancelling headphones', 1);



create unique index idx_productcode on products(productcode);
create  index idx_name_price on products(productname, productprice);

explain select productname, productprice from products
 where productname like 'i%' and productprice > 25000000;


create view view_product as
select productcode, productname , productprice, productstatus
from products;

select * from view_product;

update view_product
set productstatus = 0
where productname = 'iphone 15';

drop view view_product;


delimiter //
create procedure allproduct()
begin 
select * from products;
end //
delimiter ;

call allproduct();

delimiter //
create procedure addproduct(in id int, productcode varchar(50), productname varchar(255), productprice int, productamount int, productdescription text, productstatus tinyint)
begin 
insert into products  value  (id, productcode, productname,productprice, productamount, productdescription,productstatus);
end //
delimiter ;


call addproduct(11,'P011', 'Sony XSMAX', 10000000, 13, 'Phone', 1);

DELIMITER //

CREATE PROCEDURE updateproduct(
    IN p_id INT,
    IN p_productcode VARCHAR(50),
    IN p_productname VARCHAR(255),
    IN p_productprice INT,
    IN p_productamount INT,
    IN p_productdescription TEXT,
    IN p_productstatus TINYINT
)
BEGIN
    UPDATE products
    SET productcode = p_productcode,
        productname = p_productname,
        productprice = p_productprice,
        productamount = p_productamount,
        productdescription = p_productdescription,
        productstatus = p_productstatus
    WHERE id = p_id;
END //

DELIMITER ;


call updateproduct(11,'P011', 'Sony XSMAX', 10000000, 13, 'Phone', 0);
SET SQL_SAFE_UPDATES = 0;
SET SQL_SAFE_UPDATES = 1;

select * from products;

delimiter //
create procedure deleteproduct(in p_id int)
begin 
delete from products where id = p_id;
end //
delimiter ;

call deleteproduct(11);