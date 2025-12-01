-- Consultas de Relatórios (SELECT)

-- 1. Listar todos os alunos e seus respectivos planos (Uso de JOIN)
SELECT 
    a.Nome AS Nome_Aluno, 
    p.Nome_Plano, 
    m.Status_Matricula, 
    m.Data_Vencimento
FROM Aluno a
JOIN Matricula m ON a.ID_Aluno = m.ID_Aluno
JOIN Plano p ON m.ID_Plano = p.ID_Plano
WHERE m.Status_Matricula = 'Ativo';

-- 2. Ver a Ficha de Treino completa de um aluno específico (JOIN triplo e WHERE)
SELECT 
    f.Nome_Ficha, 
    e.Nome_Exercicio, 
    i.Series, 
    i.Repeticoes, 
    i.Carga_Inicial
FROM Ficha_Treino f
JOIN Itens_Treino i ON f.ID_Ficha = i.ID_Ficha
JOIN Exercicio e ON i.ID_Exercicio = e.ID_Exercicio
WHERE f.ID_Aluno = 1 -- Filtrando pelo Aluno Marcos (ID 1)
ORDER BY i.Ordem ASC; -- Ordenando pela sequência do treino

-- 3. Contar quantos alunos existem em cada plano (Função de Agregação e GROUP BY)
SELECT 
    p.Nome_Plano, 
    COUNT(m.ID_Matricula) AS Total_Alunos
FROM Plano p
LEFT JOIN Matricula m ON p.ID_Plano = m.ID_Plano
GROUP BY p.Nome_Plano;