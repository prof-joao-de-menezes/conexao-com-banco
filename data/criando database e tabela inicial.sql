-- Criando DataBase
-- DataBase -> banco de dados
CREATE DATABASE db_aula_python;
-- Acessar a database
USE db_aula_python;

-- Criando tabela
-- Tabela contém as colunas e seus tipos de dados
CREATE TABLE tb_turma_a(
	id INT AUTO_INCREMENT PRIMARY KEY, -- Gera valores de id automaticamente, e le como chave primária
	nome VARCHAR(100) UNIQUE, -- string
    idade INT, -- integer
    turma VARCHAR(50), -- string
    matriculado BOOLEAN, -- boleano
    data_final DATE -- date, datas com ano, mes e dia
);
-- APAGANDO DATA BASE
-- DROP DATABASE db_aula_python;
-- APAGANDO TABELAA
-- DROP TABLE tb_turma_a;

-- inserir dado na tabela
INSERT INTO tb_turma_a 
(nome, idade, turma, matriculado, data_final) VALUES
('João de Menezes', 22, 'java', TRUE, '2026-08-01'),
('Beltrano da Silva', 33, 'branco de dados', FALSE, '2026-08-01'),
('Marcão', 44, 'java', TRUE, '2026-08-01'),
('Brunão', 19, 'python', FALSE, '2026-08-01');

-- mostrar todos os valores da tabela tb_turma_a
SELECT * FROM db_aula_python.tb_turma_a;

-- mostrando informações específicas da minha tabela
SELECT * FROM tb_turma_a WHERE idade < 30;
SELECT nome, turma FROM tb_turma_a WHERE turma = 'java';

-- apagando dados da tabela
DELETE FROM tb_turma_a WHERE id = 5;

-- alterando dados da tabela
UPDATE tb_turma_a
SET idade = 55 WHERE nome = "Brunão";

UPDATE tb_turma_a
SET nome = "Bruno" WHERE id = 8;

-- alterando minha tabela
ALTER TABLE tb_turma_a 
ADD nota DECIMAL(2);

-- modificando o tipo de dado da coluna
ALTER TABLE tb_turma_a
MODIFY COLUMN nota DECIMAL(4,2);

-- modificando valores da coluna
UPDATE tb_turma_a
SET nota = 9.50 WHERE nome = 'Bruno'; -- modifica uma linha

UPDATE tb_turma_a
SET nota = 7.00; -- modifica todos os valores

INSERT INTO tb_turma_a
(nome, idade, turma, matriculado, data_final, nota)
VALUES ('Bruno', 19, 'python', FALSE, '2026-08-01', 9.00);