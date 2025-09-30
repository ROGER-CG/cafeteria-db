-- Script de modelagem / dados para a cafeteria

-- Criação da tabela produtos
CREATE TABLE produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL
);

-- Inserindo produtos
INSERT INTO produtos (nome, preco, estoque) VALUES
('Café Expresso', 5.00, 50),
('Cappuccino', 8.50, 30),
('Pão de Queijo', 4.00, 40);

-- Criação da tabela pedidos
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    data_pedido DATE NOT NULL,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto)
);

-- Inserindo pedidos
INSERT INTO pedidos (id_produto, quantidade, data_pedido) VALUES
(1, 2, '2025-09-23'),
(2, 1, '2025-09-24'),
(3, 3, '2025-09-25');
