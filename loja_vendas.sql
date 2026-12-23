CREATE TABLE produtos (id INTEGER PRIMARY KEY, nome TEXT NOT NULL, preco REAL NOT NULL, estoque INTEGER NOT NULL);
INSERT INTO produtos (nome, preco, estoque) VALUES ('Fabio', 100, 10), ('Iago', 150, 8), ('Igor Alves', 200, 5), ('Rayssa', 80, 12);
CREATE TABLE Vendas (id INTEGER PRIMARY KEY, produto_id INTEGER NOT NULL, Quantidade INTEGER NOT NULL, DATA TEXT NOT NULL, Forma_de_pagamento TEXT NOT NULL);
INSERT INTO Vendas (produto_id, Quantidade, DATA, Forma_de_pagamento) VALUES (1,2,'22-12-2026','Pix'), (2,2,'23-12-2026','Pix'), (3,2,'24-12-2026','Pix'), (4,3,'24-12-2026','Pix');
SELECT produtos.nome, Vendas.Quantidade FROM Vendas JOIN produtos ON Vendas.produto_id = produtos.id;
SELECT Vendas.Forma_de_pagamento, SUM(Vendas.Quantidade * produtos.preco) AS total FROM Vendas JOIN produtos ON Vendas.produto_id = produtos.id GROUP BY Vendas.Forma_de_pagamento;
SELECT * FROM produtos;
SELECT * FROM VENDAS;
