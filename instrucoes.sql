-- Desafio 1
ALTER TABLE alunos
ADD COLUMN telefone VARCHAR(20) NULL;

-- Desafio 2
ALTER TABLE matriculas
MODIFY COLUMN curso VARCHAR(150);

-- Desafio 3
ALTER TABLE matriculas
ADD CONSTRAINT fk_matriculas_alunos
FOREIGN KEY (aluno_id)
REFERENCES alunos(id);

-- Desafio 4
CREATE VIEW alunos_matriculados AS
SELECT
    a.id,
    a.nome,
    m.curso,
    m.data_matricula
FROM alunos a
INNER JOIN matriculas m
    ON a.id = m.aluno_id;