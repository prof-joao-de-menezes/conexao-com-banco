USE db_aula_python;

CREATE TABLE alunos(
	id INT AUTO_INCREMENT PRIMARY KEY, -- id do aluno, tabela de alunos
    nome VARCHAR(100) NOT NULL UNIQUE, -- NOT NULL -> Não deixa registrar essa váriavel sem valor
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE matricula(
	id INT AUTO_INCREMENT PRIMARY KEY, -- chave primária, id da tabela matricula
    aluno_id INT NOT NULL,
    curso VARCHAR(50) NOT NULL,
    data_matricula DATE NOT NULL,
    -- foreing key é uma chave estrangeira que faz conexão com elementos de outra tabela
    foreign key(aluno_id) REFERENCES alunos(id)
);


INSERT INTO alunos (nome, email) VALUES
("João de Menezes", "joao@aluno.com"),
("Maria Fulana", "maria@aluno.com");

SELECT * FROM alunos;

INSERT INTO matricula(aluno_id, curso, data_matricula) VALUES
(2, "Java", "2026-12-01");

SELECT * FROM matricula;

-- CONSULTA DE DADOS DE MAIS DE UMA TABELA
SELECT a.nome, m.curso, m.data_matricula
FROM matricula m
JOIN alunos a ON m.aluno_id = a.id;