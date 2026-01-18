-------- USUÁRIOS
INSERT INTO users (full_name, email) VALUES 
('João Silva', 'joao.silva@email.com'),
('Maria Oliveira', 'maria.oliveira@email.com'),
('Carlos Souza', 'carlos.souza@email.com');

INSERT INTO addresses (user_id, line1, city, state, postal_code, country, is_default) VALUES 
(1, 'Rua das Flores, 123', 'São Paulo', 'SP', '01010-000', 'Brasil', true),
(2, 'Av. Brasil, 500', 'Rio de Janeiro', 'RJ', '20020-000', 'Brasil', true),
(3, 'Rua Central, 45', 'Belo Horizonte', 'MG', '30030-000', 'Brasil', true);

-------- CATEGORIAS E PRODUTOS

INSERT INTO categories (name, description) VALUES 
('Eletrônicos', 'Gadgets, smartphones e acessórios'),
('Livros', 'Literatura nacional e internacional'),
('Casa e Jardim', 'Móveis e decoração');

-- Subcategoria (Eletrônicos > Smartphones)
INSERT INTO categories (name, description, parent_category_id) VALUES 
('Smartphones', 'Celulares de última geração', 1);

INSERT INTO products (sku, name, description, price, stock_quantity, category_id) VALUES 
('IPH15-001', 'iPhone 15 Pro', '256GB, Titanium', 8999.00, 15, 4),
('LVR-001', 'O Senhor dos Anéis', 'Edição de Luxo', 120.50, 50, 2),
('CADEIRA-GMR', 'Cadeira Gamer X', 'Ergonômica com RGB', 1500.00, 10, 3);

----- CARRINHO
INSERT INTO carts (user_id) VALUES (1), (2);

INSERT INTO carts_items (cart_id, product_id, quantity) VALUES 
(1, 1, 1), -- João tem um iPhone no carrinho
(2, 2, 3); -- Maria tem 3 livros no carrinho

INSERT INTO wishlist (user_id) VALUES (3);
INSERT INTO wishlist_items (wishlist_id, product_id) VALUES (1, 1); -- Carlos quer o iPhone

-------   PEDIDOS, ITEMS E PAGAMENTOS

-- Pedido do João
INSERT INTO orders (user_id, address_id, status, total_amount) VALUES 
(1, 1, 'completed', 8999.00);

-- Itens do pedido do João (congelando o preço da compra)
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES 
(1, 1, 1, 8999.00);

-- Pagamento do João
INSERT INTO payments (order_id, amount, method, status, transaction_id) VALUES 
(1, 8999.00, 'credit_card', 'approved', 'TX-987654321');

-------------- AVALIAÇÕES
INSERT INTO product_reviews (product_id, user_id, rating, review_text) VALUES 
(1, 1, 5, 'Melhor celular que já tive! Entrega rápida.'),
(2, 2, 4, 'O livro é ótimo, mas a capa veio um pouco amassada.');