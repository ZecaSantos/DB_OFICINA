-- CRIAÇÃO DO BANCO DE DADOS
CREATE DATABASE OFICINA;

-- ACESSANDO O BANCO DE DADOS
USE OFICINA;

-- VERIFICANDO O BANCO EM USO
STATUS

-- CRIANDO A TABELA CLIENTE
CREATE TABLE CLIENTE(
    IdCliente int primary key Auto_increment,
    Nome varchar(30) Not Null,
    Sexo enum('M','F') Not Null,
    Id_Carro int unique
);

-- CRIANDO A TABELA TELEFONE
CREATE TABLE TELEFONE(
    IdTelefone int primary key Auto_increment,
    Tipo enum('CEL','RES','COM') Not Null,
    Numero varchar(30) Not Null,
    Id_Cliente int
);

-- CRIANDO A TABELA MARCA
CREATE TABLE MARCA(
    IdMarca int primary key Auto_increment,
    MARCA varchar(30) unique
);

-- CRIANDO A TABELA CARRO
CREATE TABLE CARRO(
    IdCarro int primary key Auto_increment,
    Modelo varchar(30) Not Null,
    Placa varchar(30) Not Null unique,
    Id_Marca int
);

-- CRIANDO A TABELA DE CORES
CREATE TABLE COR(
    IdCor int primary key Auto_increment,
    Cor varchar(30) unique
);

-- CRIANDO A TABELA ASSOCIATIVA
CREATE TABLE CARRO_COR(
    Id_Carro int,
    Id_Cor int,
    primary key(Id_Carro,Id_Cor)
);


-- DEFININDO AS CONSTRAINTS

ALTER TABLE TELEFONE
ADD CONSTRAINT FK_TELEFONE_CLIENTES
FOREIGN kEY(Id_Cliente)
REFERENCES CLIENTE(IdCliente);

ALTER TABLE CLIENTE
ADD CONSTRAINT FK_CLIENTE_CARRO
FOREIGN kEY(Id_Carro)
REFERENCES CARRO(IdCarro);

ALTER TABLE CARRO
ADD CONSTRAINT FK_CARRO_MARCA
FOREIGN kEY(Id_Marca)
REFERENCES MARCA(IdMarca);

ALTER TABLE CARRO_COR
ADD CONSTRAINT FK_COR 
FOREIGN kEY(Id_Cor)
REFERENCES COR(IdCor);

ALTER TABLE CARRO_COR
ADD CONSTRAINT FK_CARRO
FOREIGN kEY(Id_Carro)
REFERENCES CARRO(IdCarro);

