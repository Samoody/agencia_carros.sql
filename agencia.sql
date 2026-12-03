create database agencia_carros;
use agencia_carros;

create table tabelamontadora (
    codmont int not null auto_increment primary key,
    montadora varchar(50) not null,
    estado varchar(2) not null
);

insert into tabelamontadora (montadora, estado) values
('FIAT', 'MG'),
('VOLKS', 'SP'),
('GM', 'SP'),
('FORD', 'SP'),
('PORSCHE', 'SP');

create table tabelaveiculos (
    codveiculo int not null auto_increment primary key,
    veiculo varchar(50) not null,
    categoria varchar(30) not null,
    preco decimal(10,2) not null,
    codmont int not null,
    foreign key (codmont) references tabelamontadora (codmont)
);

insert into tabelaveiculos (veiculo, categoria, preco, codmont) values
('uno', 'pop', 20000.00, 1),
('palio', 'pop', 25000.00, 1),
('gol', 'pop', 27000.00, 2),
('ka', 'pop', 26000.00, 4),
('camaro', 'luxo', 250000.00, 3),
('porsche', 'luxo', 1000000.00, 5);

insert into tabelamontadora (montadora, estado) values ('FERRARI', 'SP');

insert into tabelaveiculos (veiculo, categoria, preco, codmont) 
values ('ferrari 488', 'luxo', 3500000.00, 6);

select * from tabelamontadora;
select * from tabelaveiculos;

select 
    v.codveiculo as 'Código',
    v.veiculo as 'Veículo',
    v.categoria as 'Categoria',
    v.preco as 'Preço',
    m.montadora as 'Montadora',
    m.estado as 'Estado'
from tabelaveiculos v
inner join tabelamontadora m on v.codmont = m.codmont;
