# Blog Pessoal API 🚀

[cite_start]O **Blog Pessoal API** é uma Web API RESTful desenvolvida em ASP.NET Core 8 utilizada como projeto prático para o aprendizado de arquitetura em camadas, persistência de dados, segurança e integração com Inteligência Artificial[cite: 2, 11, 196]. 

[cite_start]Este projeto foi validado e aprovado com **Nota A** em todos os quesitos de qualidade de software pelo SonarQube[cite: 38, 44].

---

## 🛠️ Tecnologias e Ferramentas Utilizadas

* [cite_start]**Linguagem:** C# 12 [cite: 47]
* [cite_start]**Framework:** ASP.NET Core 8 Web API [cite: 48]
* [cite_start]**ORM:** Entity Framework Core [cite: 50]
* [cite_start]**Banco de Dados:** MySQL (via Pomelo EF Core) [cite: 49, 105]
* [cite_start]**Segurança:** ASP.NET Core Identity + JWT (JSON Web Tokens) [cite: 51]
* [cite_start]**Qualidade de Código:** SonarQube Scanner [cite: 39]
* [cite_start]**Documentação da API:** Swagger / OpenAPI [cite: 123]

---

## 🏗️ Arquitetura do Sistema

[cite_start]O projeto segue estritamente a arquitetura em camadas para garantir a separação de responsabilidades e facilidade de manutenção[cite: 14, 59]:

* [cite_start]**Controller:** Responsável por expor os endpoints HTTP e receber as requisições[cite: 60].
* [cite_start]**Service:** Onde ficam concentradas as regras de negócio e integrações externas[cite: 61, 228].
* [cite_start]**Repository:** Camada de abstração que gerencia a comunicação e persistência no banco de dados[cite: 62].
* [cite_start]**Model:** Definição das entidades do banco de dados e seus relacionamentos[cite: 63].
* [cite_start]**DTO (Data Transfer Object):** Classes auxiliares para a transferência segura de dados entre as requisições e respostas da API[cite: 64].
* [cite_start]**Data:** Contexto de acesso a dados (`AppDbContext`)[cite: 150].

---

## 🧠 Recursos de Inteligência Artificial (Desafio)

[cite_start]O projeto conta com o recurso inovador de **Resumo Inteligente de Postagens**[cite: 217]. [cite_start]Ao criar uma nova publicação, o sistema envia o texto assincronamente para a API do Google Gemini (IA), enriquecendo os dados automaticamente antes de salvá-los no banco[cite: 218, 226, 246]:

* [cite_start]**ResumoIA:** Um resumo curto de até duas linhas gerado pela IA[cite: 219, 303].
* [cite_start]**TagsIA:** Três palavras-chave contextuais sugeridas pela IA[cite: 220, 304].
* [cite_start]**CategoriaIA:** Sugestão automática da categoria mais adequada para a postagem[cite: 221, 305].

---

## 🔒 Segurança e Controle de Acesso

* [cite_start]**Criptografia de Senhas:** Implementada de forma segura através do `PasswordHasher` do ASP.NET Core Identity[cite: 51, 66].
* [cite_start]**Autenticação:** Baseada em tokens JWT gerados de forma robusta no momento do login[cite: 35, 68].
* [cite_start]**Autorização (Roles):** Bloqueio ou permissão de endpoints específicos baseados no tipo de perfil do usuário (ex: `ADMIN`, `CRIADOR`, `CONVIDADO`)[cite: 36, 67].

---

## 🛣️ Principais Endpoints da API

[cite_start]A documentação interativa completa pode ser visualizada rodando o projeto e acessando a rota `/swagger`[cite: 170, 172].

### 1. Usuários (`/api/usuarios`)
* [cite_start]`POST /api/usuarios/cadastrar` - Cria uma nova conta no sistema[cite: 73].
* [cite_start]`POST /api/usuarios/login` - Autentica o usuário e retorna o token JWT[cite: 79, 80].
* [cite_start]`PUT /api/usuarios/{id}` - Atualiza dados do perfil (Requer Token)[cite: 75].
* [cite_start]`DELETE /api/usuarios/{id}` - Remove um usuário (Requer permissão ADMIN)[cite: 77].

### 2. Postagens (`/api/postagens`)
* [cite_start]`GET /api/postagens` - Lista todas as postagens publicadas[cite: 88].
* [cite_start]`GET /api/postagens/filtro` - Filtra postagens por autor e/ou tema[cite: 90, 91].
* [cite_start]`POST /api/postagens` - Cria uma nova postagem integrando a análise por IA (Requer Token)[cite: 82, 218].
* [cite_start]`PUT /api/postagens/{id}` - Edita uma postagem existente[cite: 84].
* [cite_start]`DELETE /api/postagens/{id}` - Remove uma postagem[cite: 86].

### 3. Temas (`/api/temas`)
* [cite_start]`GET /api/temas` - Lista todos os temas cadastrados[cite: 99, 100].
* [cite_start]`POST /api/temas` - Cria um novo tema para categorização (Requer Token)[cite: 93].
* [cite_start]`PUT /api/temas/{id}` - Atualiza a descrição de um tema[cite: 95].
* [cite_start]`DELETE /api/temas/{id}` - Exclui um tema[cite: 97].

---

## ⚙️ Como Executar o Projeto Localmente

### Pré-requisitos
* .NET SDK 8 instalado.
* [cite_start]Docker (opcional, para rodar o SonarQube localmente)[cite: 113].
* [cite_start]Instância de um banco de dados MySQL ativa[cite: 124].

### Passos para Execução
1. Clone este repositório para a sua máquina local.
2. Configure a sua string de conexão com o banco de dados no arquivo `appsettings.json`.
3. [cite_start]Adicione a sua chave privada da API do Gemini no campo correspondente do `appsettings.json` (Nunca suba sua chave real para o controle de versão!)[cite: 328, 332].
4. [cite_start]Abra o terminal na raiz do projeto e execute as Migrations para estruturar o banco de dados[cite: 160]:
   ```bash
   dotnet ef database update