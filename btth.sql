
CREATE database btth;
USE btth;

-- drop database btth;

create table products (
	pro_id varchar(5) primary key,
    pro_name varchar(100) NOT NULL UNIQUE,
    pro_size enum ( 'L' , 'M' , 'XL' , 'XXL' ),
    pro_price decimal(18,2) check(pro_price > 0 ) NOT NULL
);


insert into products(pro_id , pro_name , pro_size , pro_price)
values ('P04' , 'Quần short' , 'XL' , 500000);

Update products
set pro_price = 400000
where pro_id = "P02";

Update products
set pro_price = pro_price * 1.1;

delete from products
where pro_id = "P03";



