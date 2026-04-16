create database cntt3_ss3btth;
use cntt3_ss3btth;

create table products (
	proId char(3) primary key,
    proName varchar(100) not null,
    proSize varchar(5) check(proSize in ('L', 'M', 'XL', 'XXL')),
    proPrice decimal(18,2) not null check(proPrice > 0)
);

insert into products( proId, proName, proSize, proPrice)
values	( 'P01', 'Áo sơ mi trắng', 'L', 250000),
		( 'P02', 'Quần Jean xanh', 'M', 450000),
		( 'P03', 'Quần Jean xanh', 'XL', 150000);
        
update products
set proPrice = 400000
where proId = 'P02';
        
update products
set proPrice = proPrice * 1.1;

delete from products
where proId = 'P03';

select * from products;

select proName, proSize
from products;

select * from products
where proPrice > 300000;


