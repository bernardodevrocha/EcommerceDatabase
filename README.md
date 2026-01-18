# E-commerce Database (PostgreSQL + Docker) — Schema, Seeds, dbdiagram e Queries

Este repositório reúne um **schema relacional de e-commerce** pensado para **PostgreSQL**, com execução via **Docker**, além do **arquivo DBML** para gerar o diagrama no dbdiagram.io e algumas **queries** de análise/relatórios.

---

## ✅ O que tem aqui

- **Schema (DDL)**: criação das tabelas e relacionamentos (FKs)
- **Seed (DML)**: inserts com dados de exemplo para teste
- **dbdiagram (DBML)**: arquivo para gerar a imagem do diagrama
- **Queries**: consultas prontas para relatórios básicos

---

## 🐳 Subindo o Postgres com Docker

### 1) Subir o container
No diretório do projeto:

```bash
docker compose up -d
```

Para acompanhar logs:
```bash
docker compose logs -f
```

> Se seu ambiente usa o comando antigo:
> `docker-compose up -d`

---

## 🔌 Acessando o banco

### A) Via psql dentro do container
```bash
docker compose exec postgres psql -U postgres -d ecommerce
```

### B) Via ferramenta externa (DBeaver/TablePlus)
- Host: `localhost`
- Porta: `5432`
- Usuário: o que está no seu .env
- Senha: o que está no seu .env
- Database: `ecommerce`

---

## ▶️ Rodando schema, seed e queries

> Abaixo assumo que você tem um volume mapeando a pasta `sql/` do projeto para `/sql` dentro do container.

### 1) Executar schema (criar tabelas)
```
  CREATE TABLE nome_da_tabela(...);
```

### 2) Executar seed (inserir dados)
```
  INSERT INTO tabela(...) VALUES(...);
```

### 3) Executar queries (relatórios)
```
  SELECT ... FROM tabela;
```

---

## 📁 Estrutura sugerida do repositório

```
├─ docker-compose.yml
├─ querys/
│  ├─ addData.sql
│  ├─ rela_operacional.sql
|  tablesPostgres.sql
│  dbDiagram.sql
└─ README.md
```

> Se você preferir, também pode colocar tudo em **um único** `schema.sql` (schema + seed + queries), mas manter separado facilita manutenção.

---

## 🧠 Visão geral do modelo

### Principais tabelas
- **users**: usuários da plataforma
- **addresses**: endereços do usuário (`is_default`)
- **categories**: categorias + subcategorias (`parent_category_id`)
- **products**: produtos com estoque e categoria
- **product_images**: imagens de produtos
- **carts**: carrinho por usuário
- **carts_items**: itens do carrinho
- **orders**: pedidos
- **order_items**: itens do pedido (com `unit_price` para “congelar” o preço)
- **payments**: pagamentos do pedido
- **product_reviews**: avaliações
- **wishlist**: lista de desejos por usuário
- **wishlist_items**: itens da lista de desejos

### Relações (FK)
- `addresses.user_id` → `users.id` (cascade)
- `categories.parent_category_id` → `categories.id` (auto-relacionamento)
- `products.category_id` → `categories.id`
- `product_images.product_id` → `products.id` (cascade)
- `carts.user_id` → `users.id` (cascade)
- `carts_items.cart_id` → `carts.id` (cascade)
- `carts_items.product_id` → `products.id`
- `orders.user_id` → `users.id`
- `orders.address_id` → `addresses.id`
- `order_items.order_id` → `orders.id` (cascade)
- `order_items.product_id` → `products.id`
- `payments.order_id` → `orders.id` (cascade)
- `product_reviews.product_id` → `products.id` (cascade)
- `product_reviews.user_id` → `users.id` (cascade)
- `wishlist.user_id` → `users.id` (cascade)
- `wishlist_items.wishlist_id` → `wishlist.id` (cascade)
- `wishlist_items.product_id` → `products.id` (cascade)

---

## 🗺️ dbdiagram (DBML)

O **dbDiagram.sql** do projeto é o DBML para o **dbdiagram.io**, onde você gera a imagem da arquitetura/modelo, como está na imagem.

### Como gerar o diagrama
1. Acesse o dbdiagram.io
2. Cole o conteúdo do arquivo `dbdiagram/schema.dbml`
3. Gere/exporte o diagrama (PNG/SVG)

---

## 🌱 Seed (dados de exemplo)

O seed inclui:
- 3 usuários + endereços
- 4 categorias (inclui subcategoria Smartphones)
- 3 produtos
- carrinho + itens
- wishlist + item
- pedido + itens + pagamento
- avaliações

---

## 📊 Queries prontas (exemplos)

### 1) Top 10 produtos mais adicionados ao carrinho (por contagem)
```sql
SELECT
  ci.product_id AS produto_id,
  p.name AS produto_nome,
  COUNT(*) AS total_adicoes
FROM carts_items ci
JOIN products p ON p.id = ci.product_id
GROUP BY ci.product_id, p.name
ORDER BY total_adicoes DESC
LIMIT 10;
```

### 2) Top 10 produtos mais adicionados ao carrinho (por quantidade somada)
```sql
SELECT
  ci.product_id AS produto_id,
  p.name AS produto_nome,
  SUM(ci.quantity) AS total_quantidade
FROM carts_items ci
JOIN products p ON p.id = ci.product_id
GROUP BY ci.product_id, p.name
ORDER BY total_quantidade DESC
LIMIT 10;
```

### 3) Pedidos por status (ranking)
```sql
SELECT
  status AS status_entrega,
  COUNT(*) AS total_pedidos
FROM orders
GROUP BY status
ORDER BY total_pedidos DESC
LIMIT 10;
```

---

## 🛠️ Troubleshooting rápido

### Erro: `relation "orders" does not exist`
Você está rodando query antes de criar tabelas ou no banco/schema errado.

Dentro do `psql`:
```sql
SELECT current_database();
SHOW search_path;
\dt
```

---

![Diagrama do Banco de Dados](./img/diagrama.png)

## 📌 Próximos passos (opcional)
- Criar índices: `orders(status)`, `carts_items(product_id)`, `products(category_id)`
- Validar regras: `quantity > 0`, `price >= 0`
- Criar views para relatórios
- Adicionar trigger para atualizar `updated_at` automaticamente

---

## Licença
Projeto para estudo e portfólio. Bernardo Rocha
