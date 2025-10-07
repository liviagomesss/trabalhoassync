````markdown
# 🚀 Sistema de Gerenciamento de Usuários

Aplicação web em **Node.js**, **Express** e **Sequelize** com **MySQL**, para gerenciar usuários e seus endereços.

## Como Rodar

1. Instale dependências:

```bash
npm install
npm install nodemon --save-dev
````

2. Crie o banco no MySQL:

```sql
CREATE DATABASE nodesequelize CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

3. Ajuste o arquivo `db/conn.js` com seu usuário e senha do MySQL.

4. Adicione o script dev no `package.json`:

```json
"dev": "nodemon index.js"
```

5. Execute a aplicação:

```bash
npm run dev
```

Acesse [http://localhost:3000](http://localhost:3000)

## Explicação do Código e Funcionalidades

* **index.js** – Configura o servidor, rotas e integração com Handlebars.
* **db/conn.js** – Conexão com o MySQL via Sequelize.
* **models/User.js & Address.js** – Definem as tabelas, validações e relacionamento Um-para-Muitos (`User.hasMany(Address)`).
* **views/** – Templates HTML para listar, criar, editar e excluir usuários e endereços.
* **public/** – Arquivos estáticos (CSS).

**Funcionalidades:**

* CRUD completo de usuários
* Adicionar, listar e remover endereços relacionados a cada usuário
* Validações básicas de dados nos modelos
* Sincronização automática do Sequelize com o banco

