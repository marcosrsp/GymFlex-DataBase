-- Script de Manutenção e Atualização de Dados (DML)

-- --- EXEMPLOS DE UPDATE (ATUALIZAR DADOS) ---

-- 1. Atualizar o telefone de um aluno (Ex: Mudou de número)
UPDATE Aluno 
SET Telefone = '(11) 97777-8888' 
WHERE Nome = 'Marcos Pereira'; -- Usando o nome é mais seguro se não soubermos o ID

-- 2. Reajuste de preço: Aumentar o valor do plano Mensal em 10%
UPDATE Plano 
SET Preco = Preco * 1.10 
WHERE Nome_Plano = 'Mensal';

-- 3. Ajuste de treino: Aumentar a carga do exercício na ficha
-- (Assume-se ID_Ficha = 1 e ID_Exercicio = 1 como Supino)
UPDATE Itens_Treino 
SET Carga_Inicial = 25.00 
WHERE ID_Ficha = 1 AND ID_Exercicio = 1;


-- --- EXEMPLOS DE DELETE (APAGAR DADOS) ---

-- 1. Remover um item específico de uma ficha de treino
-- O aluno parou de fazer o exercício de ID 3 (Agachamento)
DELETE FROM Itens_Treino 
WHERE ID_Ficha = 1 AND ID_Exercicio = 3;

-- 2. Exclusão Segura (Criando um dado apenas para testar a exclusão)
-- Primeiro, vamos criar um exercício errado/temporário
INSERT INTO Exercicio (ID_Grupo_Muscular, Nome_Exercicio) 
VALUES (1, 'Exercicio Teste Para Deletar');

-- Agora, vamos excluí-lo (Isso garante que o DELETE funcione e afete 1 linha)
DELETE FROM Exercicio 
WHERE Nome_Exercicio = 'Exercicio Teste Para Deletar';

-- 3. Limpeza de acessos antigos (Exemplo prático)
-- Deleta acessos com mais de 1 ano (apenas exemplo, pois a tabela está vazia agora)
DELETE FROM Acesso 
WHERE Data_Hora_Acesso < '2022-01-01 00:00:00';