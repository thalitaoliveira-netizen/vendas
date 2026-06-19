CREATE DATABASE LOJA;

-- Selecionar banco de dados
USE LOJA;

-- Tabela de clientes
CREATE TABLE CLIENTE (
    ID_CLIENTE INT AUTO_INCREMENT PRIMARY KEY,
    NOME VARCHAR(100),
    EMAIL VARCHAR(100),
    DATA_CADASTRO DATE
);

-- Inserir dados de exemplo
INSERT INTO CLIENTE (
    NOME,
    EMAIL,
    DATA_CADASTRO
)
VALUES
('João Silva', 'joao@email.com', '2026-06-18'),
('Maria Souza', 'maria@email.com', '2026-06-18'),
('Pedro Santos', 'pedro@email.com', '2026-06-19'),
('Ana Costa', 'ana@email.com', '2026-06-19'),
('Lucas Lima', 'lucas@email.com', '2026-06-19');

-- Criar função para contar clientes cadastrados em uma data
DELIMITER $$

CREATE FUNCTION TOTAL_CLIENTES_DIA(
    DATA_CONSULTA DATE
)
RETURNS INT
DETERMINISTIC
BEGIN

    DECLARE TOTAL INT;

    SELECT COUNT(*)
    INTO TOTAL
    FROM CLIENTE
    WHERE DATA_CADASTRO = DATA_CONSULTA;

    RETURN TOTAL;

END $$

DELIMITER ;

-- Exemplo de uso da função
SELECT TOTAL_CLIENTES_DIA('2026-06-19') AS TOTAL_CLIENTES;

