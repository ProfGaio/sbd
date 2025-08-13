-- ACESSA O BANCO DE DADOS 
USE clinica_medica;
-- MOSTRA O NOME DAS TABELAS EXISTENTES NO BD
SHOW TABLES;
-- MOSTRA OS CAMPOS DA TABELA MEDICO
DESC medico;
-- MOSTRA OS CAMPOS DA TABELA PACIENTE
DESC paciente;
-- MOSTRA OS CAMPOS DA TABELA CONSULTA
DESC consulta;
-- MOSTRA OS CAMPOS DA TABELA ESPECIALIDADE
DESC especialidade;
-- EXIBIR DADOS DA TABELA MEDICO
SELECT * FROM medico;
-- EXIBIR DADOS DA TABELA PACIENTE
SELECT * FROM paciente;
-- EXIBIR DADOS DA TABELA CONSULTA
SELECT * FROM consulta;
-- EXIBIR DADOS DA TABELA ESPECIALIDADE
SELECT * FROM especialidade;

-- Exibir Nome do médico e de sua especialidade
SELECT medico.nome, especialidade.nome 
FROM medico JOIN especialidade ON
medico.id_especialidade = especialidade.id;

-- Quantos médicos existem para cada especialidade
SELECT especialidade.nome as Especialidade, 
COUNT(medico.id) as "Qtde de Médicos" from especialidade
join medico on especialidade.id = medico.id_especialidade 
GROUP BY especialidade.nome;

