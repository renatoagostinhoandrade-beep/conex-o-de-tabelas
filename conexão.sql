-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.cliente (
  id_cliente integer NOT NULL,
  nome character varying,
  idade integer,
  genero character varying,
  CONSTRAINT cliente_pkey PRIMARY KEY (id_cliente)
);
CREATE TABLE public.endereco (
  id_endereco integer NOT NULL,
  cliente_id integer UNIQUE,
  rua character,
  cep integer,
  CONSTRAINT endereco_pkey PRIMARY KEY (id_endereco),
  CONSTRAINT endereco_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.cliente(id_cliente)
);
CREATE TABLE public.pedido (
  id_pedido integer NOT NULL,
  cliente_id integer,
  CONSTRAINT pedido_pkey PRIMARY KEY (id_pedido),
  CONSTRAINT pedido_cliente_id_fkey FOREIGN KEY (cliente_id) REFERENCES public.cliente(id_cliente)
);
CREATE TABLE public.produto (
  id_produto integer NOT NULL,
  nome character varying,
  peso numeric,
  descrição character,
  CONSTRAINT produto_pkey PRIMARY KEY (id_produto)
);
CREATE TABLE public.pedido_produto (
  pedido_id integer NOT NULL,
  produto_id integer NOT NULL,
  CONSTRAINT pedido_produto_pkey PRIMARY KEY (pedido_id, produto_id),
  CONSTRAINT pedido_produto_pedido_id_fkey FOREIGN KEY (pedido_id) REFERENCES public.pedido(id_pedido),
  CONSTRAINT pedido_produto_produto_id_fkey FOREIGN KEY (produto_id) REFERENCES public.produto(id_produto)
);
