Project e_commerce{
  Note: 'Esquema Relacional para plataforma de e-commerce'
  database_type: 'PostgreSQL'
}

Table users {
  id int [pk, increment]
  email varchar(255) [not null]
  full_name varchar(255) [not null]
  created_at timestamp [default: `NOW()`]
  updated_at timestamp [default: `NOW()`]
  Note: 'Usuários da plataforma'
}

Table addresses {
  id int [pk, increment]
  user_id int [ref: > users.id, not null]
  line1 varchar(255) [not null]
  city varchar(100) [not null]
  state varchar(100) [not null]
  postal_code varchar(20) [not null]
  country varchar(100) [not null]
  is_default bool [default: false]
  created_at timestamp [default: `NOW()`]
  updated_at timestamp [default: `NOW()`]
  Note: 'Endereços vinculados aos usuários'
}

Table categories {
  id int [pk, increment]
  name varchar(100) [not null, unique]
  description text
  parent_category_id int [ref: > categories.id]
  created_at timestamp [default: `now()`]
  updated_at timestamp [default: `now()`]
  Note: 'Categorias de Produtos'
}

Table products{
  id int [pk, increment]
  sku varchar(50) [not null, unique]
  name varchar(255) [not null]
  description text
  price decimal(10,2) [not null]
  stock_quantity int [not null]
  category_id int [ref: > categories.id, not null]
  created_at timestamp [default: `now()`]
  updated_at timestamp [default: `now()`]
  Note: 'Produtos Disponíveis para venda'
}

Table product_images{
  id in [pk, increment]
  product_id int [ref: > products.id, not null]
  image_url varchar(500) [not null]
  alt_text varchar(255)
  sort_order int [default: 0]
  created_at timestamp [default: `now()`]
  updated_at timestamp [default: `now()`]
  Note: 'Imagens associadas aos produtos'
}

Table carts {
  id int [int, increment]
  user_id int [ref: > users.id, not null]
  created_at timestamp [default: `now()`]
  updated_at timestamp [default: `now()`]
  Note: 'Carrinho de compras por usuário'
}

Table carts_items{
  id int [pk, increment]
  cart_id int [ref: > carts.id, not null]
  product_id int [ref: > products.id, not null]
  quantity int [not null, default: 1]
  added_at timestamp [default: `now()`]
  updated_at timestamp [default: `NOW()`]
  Note: 'Categorias de Produtos'
}

Table orders{
  id int [pk, increment]
  user_id int [ref: > users.id, not null]
  adress_id int [ref: > addresses.id, not null]
  order_date timestamp [dedault: `now()`]
  status varchar(50) [not null, default: `pending`]
  total_amount decimal(12,2) [not null]
  created_at timestamp [default: `now()`]
  updated_at timestamp [default: `now()`]
  Note: 'Pedidos realizados'
}

Table order_items{
  id int [pk, increment]
  order_id int [ref: > orders.id, not null]
  product_id int [ref: > products.id, not null]
  created_at timestamp [default: `now()`]
  updated_at timestamp [default: `now()`]
  Note: 'Pedidos realizados'
}
