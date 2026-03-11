# Doterra

Sistema web em Ruby on Rails para gerenciamento de operacao comercial, com foco em cadastro de clientes, consultores, usuarios, produtos, catalogo, pedidos e controle de estoque.

## Visao geral

O projeto centraliza rotinas de acompanhamento comercial:

- cadastro e autenticacao de usuarios com Devise
- cadastro de clientes e consultores
- cadastro de produtos e categorias
- montagem de catalogo por usuario
- criacao e acompanhamento de pedidos
- marcacao de faturamento/pagamentos
- controle de estoque por item de catalogo

O `root` da aplicacao aponta para a tela de novo pedido (`requests#new`), o que indica que o fluxo principal do sistema gira em torno do lancamento de pedidos.

## Stack utilizada

- Ruby `2.6.5`
- Rails `5.2.3`
- SQLite3
- Devise
- Simple Form
- Ransack
- Pagy
- Paperclip
- Yarn/Node.js para assets do Rails

## Requisitos

Antes de rodar o projeto localmente, tenha instalado:

- Ruby `2.6.5`
- Bundler
- Node.js
- Yarn
- SQLite3

## Como executar localmente

1. Instale as dependencias Ruby:

```bash
bundle install
```

2. Instale as dependencias JavaScript:

```bash
yarn install
```

3. Crie e popule o banco:

```bash
bin/rails db:setup
```

4. Inicie o servidor:

```bash
bin/rails server
```

5. Acesse no navegador:

```text
http://localhost:3000
```

## Banco de dados

O projeto esta configurado por padrao para usar SQLite:

- desenvolvimento: `db/development.sqlite3`
- teste: `db/test.sqlite3`
- producao: `db/production.sqlite3`

Os seeds incluem dados base para:

- estado de Rondonia
- cidades
- tipos de usuario
- categorias

Para recarregar os seeds manualmente:

```bash
bin/rails db:seed
```

## Autenticacao

A autenticacao e feita com Devise em `User`.

Funcionalidades presentes:

- login
- cadastro
- recuperacao de senha
- gerenciamento basico de sessao

## Principais modulos

### Pedidos

- CRUD de pedidos via `RequestsController`
- filtro/listagem de pedidos
- pedidos por cliente
- marcacao de pedidos faturados

### Usuarios

- cadastro de usuarios administrativos e consultores
- controle de ativacao/desativacao
- historico de pagamentos
- configuracao de dia de pagamento

### Clientes

- cadastro com dados pessoais e endereco
- associacao com cidade e usuario

### Produtos e catalogo

- cadastro de produtos por categoria
- composicao de catalogo
- edicao e remocao de itens do catalogo

### Estoque

- controle de quantidades por item de catalogo

## Estrutura do projeto

```text
app/
  controllers/   # regras das telas e fluxos principais
  models/        # entidades do dominio
  services/      # servicos de apoio para usuarios, consultores e estoque
  views/         # templates ERB
config/          # rotas, ambientes e inicializadores
db/              # schema, migrations e seeds
public/          # arquivos estaticos
test/            # testes automatizados
```

## Rotas relevantes

Algumas rotas importantes da aplicacao:

- `/` -> novo pedido
- `/requests` -> listagem de pedidos
- `/clients` -> clientes
- `/products` -> produtos
- `/consultants` -> consultores
- `/users` -> usuarios
- `/catalog-list` -> catalogo
- `/stock/stock` -> estoque

Para listar todas as rotas:

```bash
bin/rails routes
```

## Docker

O repositorio possui `Dockerfile` e `start.sh`, mas a configuracao parece antiga e merece revisao antes de uso em producao. Alguns pontos:

- o container usa Ruby `2.6.3`, enquanto o projeto declara `2.6.5`
- o diretório de trabalho do container esta nomeado como `/raridade`
- o script executa `bundle update`, o que pode alterar dependencias de forma nao deterministica

Se for usar Docker, trate a configuracao atual como ponto de partida, nao como ambiente de producao validado.

## Testes

Para executar a suite de testes:

```bash
bin/rails test
```

## Observacoes

- Existe `config/master.key` versionado no repositorio. Para projetos reais, isso nao e recomendado.
- O `package.json` tem nome antigo (`raridade-mk`), sugerindo que o projeto foi adaptado a partir de outra base.
- Ha referencias no codigo e nos seeds a catalogo de produtos e operacao regional em Rondonia.

## Melhorias sugeridas

- atualizar o stack Rails/Ruby
- revisar o Dockerfile e o `start.sh`
- remover segredos versionados do repositório
- padronizar nomes do projeto em todos os arquivos
- ampliar a cobertura de testes
