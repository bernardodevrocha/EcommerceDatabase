------ Relatórios Operacionais de um ecommerce

-- 1. Pedidos do dia
SELECT COUNT(*) AS total_pedidos,
       SUM(total_amount) AS total_vendas
FROM orders
WHERE DATE(order_date) = CURRENT_DATE;

-- 2. Pedidos por status
SELECT status,
       COUNT(*) AS total_pedidos
FROM orders
WHERE DATE(order_date) >= NOW() - INTERVAL '7 days'
GROUP BY status
ORDER BY total_pedidos DESC;

-- 3. Top 10 produtos mais vendidos do mês
SELECT order_items.product_id,
       SUM(order_items.quantity) AS total_vendido,
       SUM(order_items.unit_price) AS receita_gerada
FROM order_items
JOIN orders o ON order_items.order_id = o.id
JOIN products ON products.id = order_items.product_id 
WHERE DATE(o.order_date) >= (NOW() - INTERVAL '30 days')
GROUP BY order_items.product_id
ORDER BY total_vendido DESC
LIMIT 10;

-- 4. Faturamento por método de pagamento (últimos 30 dias)

SELECT payments.method AS metodo_pagamento,
       COUNT(orders.id) AS total_pedidos,
       SUM(orders.total_amount) AS total_faturamento
FROM payments
JOIN orders ON payments.order_id = orders.id
WHERE DATE(payments.payment_date) >= (NOW() - INTERVAL '30 days')
GROUP BY payments.method
ORDER BY total_faturamento DESC;

-- 5. Clientes com maior volume de compras

SELECT 
      users.id AS cliente_id,
      users.full_name AS cliente_nome,
      COUNT(orders.id) AS total_pedidos,
      SUM(orders.total_amount) AS total_gasto
FROM users
JOIN orders ON users.id = orders.user_id
GROUP BY users.id, users.full_name
ORDER BY total_gasto DESC
LIMIT 10;

-- 6. Produtos com estoque baixo

SELECT 
      id AS produto_id,
      name AS produto_nome,
      stock_quantity AS quantidade_estoque
FROM products
WHERE stock_quantity < 10
ORDER BY quantidade_estoque ASC;

-- 7. Pedidos por dia (últimos 30 dias)

SELECT
      DATE(order_date) AS data_pedido,
      COUNT(*) AS total_pedidos,
      SUM(total_amount) AS total_vendas
FROM orders
WHERE DATE(order_date) >= (NOW() - INTERVAL '30 days')
GROUP BY DATE(order_date)
ORDER BY data_pedido ASC;

-- 8. Status de entrega dos pedidos
SELECT
      status AS status_entrega,
      COUNT(*) AS total_pedidos
FROM orders
GROUP BY status_entrega
ORDER BY total_pedidos DESC
LIMIT 10;

-- 9. Avaliação média por produto
SELECT
      product_id AS producto_id,
      products.name AS produto_name,
      AVG(rating) AS avaliacao_media,
      COUNT(*) AS total_avaliacoes
FROM product_reviews
JOIN products ON products.id = product_reviews.product_id
GROUP BY product_id, products.name
HAVING COUNT(*) >= 5
ORDER BY avaliacao_media DESC
LIMIT 10;

-- 10. Produtos mais adicionados aos carrinhos
SELECT
      carts_items.product_id AS produto_id,
      products.name AS produto_nome,
      COUNT(carts_items.id) AS total_adicoes
FROM carts_items
JOIN products ON products.id = carts_items.product_id
GROUP BY carts_items.product_id, products.name
ORDER BY total_adicoes
LIMIT 10;