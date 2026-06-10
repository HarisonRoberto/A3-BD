-- ==========================================
-- PARTE 1: DDL (Definição de Dados)
-- ==========================================

-- Criando a tabela CURSO primeiro, pois ela é referenciada por outras tabelas
CREATE TABLE CURSO (
    CodCurso INT NOT NULL,
    NomeCurso VARCHAR(100) NOT NULL,
    Coordenador VARCHAR(100) NOT NULL,
    CONSTRAINT PK_CURSO PRIMARY KEY (CodCurso)
);

-- Criando a tabela ALUNO
CREATE TABLE ALUNO (
    Matricula INT NOT NULL,
    NomeAluno VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    CodCurso INT NOT NULL,
    CONSTRAINT PK_ALUNO PRIMARY KEY (Matricula),
    CONSTRAINT UN_ALUNO_EMAIL UNIQUE (Email),
    CONSTRAINT FK_ALUNO_CURSO FOREIGN KEY (CodCurso) REFERENCES CURSO(CodCurso)
);

-- Criando a tabela DISCIPLINA
CREATE TABLE DISCIPLINA (
    CodDisciplina INT NOT NULL,
    NomeDisciplina VARCHAR(100) NOT NULL,
    Creditos INT NOT NULL,
    CodCurso INT NOT NULL,
    CONSTRAINT PK_DISCIPLINA PRIMARY KEY (CodDisciplina),
    CONSTRAINT FK_DISCIPLINA_CURSO FOREIGN KEY (CodCurso) REFERENCES CURSO(CodCurso)
);

-- Criando a tabela MATRICULA
-- Nota: Usamos CodMatricula, CodDisciplina e AnoSemestre como chave composta
CREATE TABLE MATRICULA (
    CodMatricula INT NOT NULL,
    CodDisciplina INT NOT NULL,
    AnoSemestre VARCHAR(10) NOT NULL, -- Exemplo: '2026/1'
    NotaFinal DECIMAL(4,2),           -- Permite notas quebradas (ex: 8.5) e pode ser NULL se o semestre estiver em curso
    CONSTRAINT PK_MATRICULA PRIMARY KEY (CodMatricula, CodDisciplina, AnoSemestre),
    CONSTRAINT FK_MATRICULA_ALUNO FOREIGN KEY (CodMatricula) REFERENCES ALUNO(Matricula),
    CONSTRAINT FK_MATRICULA_DISCIPLINA FOREIGN KEY (CodDisciplina) REFERENCES DISCIPLINA(CodDisciplina)
);


-- ==========================================
-- PARTE 2: DQL (Consultas)
-- ==========================================

-- Consulta 1: Disciplinas com mais de 4 créditos.
SELECT CodDisciplina, NomeDisciplina, Creditos
FROM DISCIPLINA
WHERE Creditos > 4;


-- Consulta 2: Nome do Aluno, Nome da Disciplina e Nota Final (Joins).
SELECT 
    A.NomeAluno, 
    D.NomeDisciplina, 
    M.NotaFinal
FROM MATRICULA M
INNER JOIN ALUNO A ON M.CodMatricula = A.Matricula
INNER JOIN DISCIPLINA D ON M.CodDisciplina = D.CodDisciplina;


-- Consulta 3: Média geral de notas por Nome do Curso (Agregação).
-- Nota: Precisamos passar por MATRICULA -> DISCIPLINA (ou ALUNO) -> CURSO para ligar as notas ao nome do curso.
SELECT 
    C.NomeCurso,
    ROUND(AVG(M.NotaFinal), 2) AS MediaGeral
FROM MATRICULA M
INNER JOIN DISCIPLINA D ON M.CodDisciplina = D.CodDisciplina
INNER JOIN CURSO C ON D.CodCurso = C.CodCurso
GROUP BY C.NomeCurso;
