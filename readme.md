## 🛢️ My Games List Database
Banco de dados relacional para gerenciamento de jogos digitais, modelando com PostgreSQL e containerizando com Docker.

---

### 🚀 Tecnologias utilizadas
- **PostgreSQL:** Utilizado para criação das tabelas e povoação do banco de dados. Além para criação de queries SQL.

- **Docker:** Utilizado para criação do container e volumes. Com a imagem do 
Postgre para servir o nosso database em 
um desenvolvimento local.

---

### 📃 Documentação
**Diagrama Entidade Relacionamento**

[📃DER](./pdf/entity-relationship-diagram.pdf)

--- 

### Prototipagem
Foi criado migrations e seeds em conjunto para exemplificar a modelagem de dados e explicar o relacionamento entre as tabelas. Então os dados são para mostrar o uso, não contendo informações legitimas do Database.

---

### 📂 Estrutura de pasta
**Pasta seed:** contém as migrations e seeds
para povoar as 4 tabelas existentes. 

**Pasta queries:** contém as consultas
com [SELECT E JOINS], simulando
casos de uso.

---

### ⚙️ Variáveis de ambiente 
Foi utilizada variáveis de ambiente para
conexão com database e proteção de credenciais, segue um exemplo ficticio

**.env-example**

POSTGRES_USER=user-example
POSTGRES_PASSWORD=passoword1234
POSTGRES_NAME=my-db

---

### 📦 Como rodar localmente
- **git clone** url-do-projeto
- **cd** nome da pasta
- **docker compose up -d**