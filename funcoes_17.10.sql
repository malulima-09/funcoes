create database estoque;
use estoque;

create table vendas(
id_venda integer,
produto varchar(50),
quantidade integer,
preco double
);
insert into vendas (id_venda,produto,quantidade,preco) 
values (1,'ProdutoA',10,19.99),
(2,'ProdutoB',5,29.99),
(3,'ProdutoA',8,19.99),
(4,'ProdutoC',15,39.99),
(5,'ProdutoB',12,29.99),
(6,'ProdutoC',7,39.99);
select * from vendas;

select count(*) as total_vendas
from vendas;

select sum(quantidade) as total_vendas
from vendas;

select avg(preco) as preco_medio
from vendas;

select min(preco) as menor_preco
from vendas;
select max(preco) as maior_preco
from vendas;

select produto, count(*) as total_vendas
from vendas
group by produto;

#group by + sum
select produto, sum(quantidade) as total_produtos_vendidos
from vendas
group by produto;

#group by + avg
select produto, avg(preco) as preco_medio
from vendas
group by produto;

#group by 
select produto, min(preco) as menor_preco
from vendas
group by poduto;
select produto, max(preco) as maior_preco
from vendas
group by poduto;

#group by com having
select produto,sum(quantidade) as total_quantidade
from vendas
group by produto
having total_quantidade > 18;

select * from vendas
order by preco asc;

select * from vendas
limit 3;

select produto,preco,
	(select max(preco) from vendas) as maior_produto
from vendas;

select produto,preco
from vendas
where preco > (select avg(preco) from vendas);

create database bd_ativFuncao;
use bd_ativFuncao;

create table funcionario(
cod_func integer,
nomefunc varchar(50),
sexofunc varchar(50),
bairrofunc varchar(50),
salfunc double,
setorfunc varchar(50)
);

insert into funcionario (cod_func,nomefunc,sexofunc,bairrofunc,salfunc,setorfunc) 
values (1,'Larissa Menezes','F','Jabaquara',1200.00,'Marketing'),
(2,'Selma Nunes','F','Grajaú',3800.00,'Vendas'),
(3,'Leandro Henrique','M','Socorro',2950.00,'RH'),
(4,'Amelia Jeremias','F','Socorro',4200.00,'Marketing'),
(5,'Claudio Jorge Silva','M','Jabaquara',1480.00,'Vendas'),
(6,'Luciano Souza','M','Pedreira',1000.00,'Vendas'),
(7,'Gabriela Santos Nunes','F','Jurubatuba',4150.00,''),
(8,'Rafaela Vieira Jr','F','Jabaquara',700.00,'Marketing'),
(9,'Suzana Crispim','F','Grajaú',5600.00,'Produção'),
(10,'Sabrina Oliveira Castro','F','Pedreira',2900.00,'Marketing'),
(11,'Jarbas Silva Nunes','M','Jurubatuba',5300.00,'Produção'),
(12,'Ralf Borges','M','Jabaquara',1600.00,'Marketing');
select * from funcionario;




