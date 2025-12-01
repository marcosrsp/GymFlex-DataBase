-- Script de Inserção de Dados (DML)
-- Aluno: Marcos Roberto Santana Pereira

-- 1. Inserindo Grupos Musculares Básicos
INSERT INTO Grupo_Muscular (Nome_Grupo) VALUES 
('Peito'), ('Costas'), ('Pernas'), ('Bíceps'), ('Tríceps'), ('Ombros');

-- 2. Inserindo os Planos da Academia
INSERT INTO Plano (Nome_Plano, Preco) VALUES 
('Mensal', 120.00), 
('Semestral', 600.00), 
('Anual', 1000.00);

-- 3. Inserindo Instrutores
INSERT INTO Instrutor (Nome, Email, CPF) VALUES 
('Carlos Silva', 'carlos@gymflex.com', '111.222.333-44'),
('Ana Souza', 'ana@gymflex.com', '555.666.777-88');

-- 4. Inserindo Alunos (Dados Fictícios)
INSERT INTO Aluno (Nome, CPF, Data_Nascimento, Telefone, Email) VALUES 
('Marcos Pereira', '999.888.777-66', '1995-05-20', '(11) 99999-1234', 'marcos@email.com'),
('João da Silva', '123.456.789-00', '2000-10-10', '(21) 98888-5678', 'joao@email.com'),
('Maria Oliveira', '444.555.666-77', '1998-03-15', '(31) 97777-0000', 'maria@email.com');

-- 5. Inserindo Exercícios (Ligando ao Grupo Muscular pelos IDs gerados 1, 2, 3...)
INSERT INTO Exercicio (ID_Grupo_Muscular, Nome_Exercicio, Link_Video_Demo) VALUES 
(1, 'Supino Reto', 'youtube.com/supino'),      -- ID 1 (Peito)
(2, 'Puxada Alta', 'youtube.com/puxada'),      -- ID 2 (Costas)
(3, 'Agachamento Livre', 'youtube.com/agachamento'); -- ID 3 (Pernas)

-- 6. Matriculando Alunos (Cuidado: Assume-se que Marcos é ID 1 e João é ID 2)
INSERT INTO Matricula (ID_Aluno, ID_Plano, Data_Inicio, Data_Vencimento, Status_Matricula) VALUES 
(1, 3, '2023-01-01', '2024-01-01', 'Ativo'), -- Marcos no Plano Anual
(2, 1, '2023-06-01', '2023-07-01', 'Ativo'); -- João no Plano Mensal

-- 7. Criando Fichas de Treino
INSERT INTO Ficha_Treino (ID_Aluno, ID_Instrutor, Nome_Ficha, Data_Criacao, Observacoes) VALUES 
(1, 1, 'Adaptação A', '2023-01-02', 'Foco em execução correta'),
(2, 2, 'Hipertrofia B', '2023-06-02', 'Aumentar carga progressivamente');

-- 8. Adicionando Itens (Exercícios) nas Fichas
INSERT INTO Itens_Treino (ID_Ficha, ID_Exercicio, Series, Repeticoes, Carga_Inicial, Ordem) VALUES 
(1, 1, 3, '12', 20.00, 1), -- Supino na ficha do Marcos
(1, 3, 3, '15', 10.00, 2), -- Agachamento na ficha do Marcos
(2, 2, 4, '10', 40.00, 1); -- Puxada na ficha do João