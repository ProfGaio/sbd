CREATE DATABASE IF NOT EXISTS RECURSOS_TI;
USE RECURSOS_TI;
CREATE TABLE IF NOT EXISTS ORCAMENTO(item int PRIMARY KEY,
marca_modelo VARCHAR(60) not null, descricao varchar(100), 
quantidade int, volume varchar(20), 
preco decimal(5,2), fornecedor varchar(35));

drop table orcamento;

# EM CASO DE RESTRIÇÃO DE PASTA PARA IMPORTAÇÃO DE DADOS
SHOW VARIABLES LIKE "secure_file_priv";

# COMANDO PARA IMPORTAR OS DADOS DO ARQUIVO CSV
LOAD DATA INFILE 'C:\\ProgramData\\MySQL\\MySQL Server 8.4\\Uploads\\Orcamento_Hardware.csv'
INTO TABLE orcamento
FIELDS TERMINATED BY ';' 
IGNORE 1 ROWS;


LOAD DATA INFILE 'C:\ProgramData\MySQL\MySQL Server 8.4\Uploads\Orcamento_Hardware.csv' 

SELECT * FROM orcamento;

