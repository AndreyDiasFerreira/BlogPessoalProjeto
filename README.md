# Blog Pessoal API 🚀

O **Blog Pessoal API** é uma Web API RESTful desenvolvida em ASP.NET Core 8, servindo como projeto prático para o aprendizado de arquitetura em camadas, persistência de dados, segurança e integração com Inteligência Artificial. Este projeto foi validado e aprovado com **Nota A** em todos os quesitos de qualidade pelo SonarQube.

---

## 🛠️ Tecnologias e Ferramentas
* **Linguagem:** C# 12+
* **Framework:** ASP.NET Core 8 Web API
* **ORM:** Entity Framework Core
* **Banco de Dados:** MySQL ou PostgreSQL
* **Segurança:** ASP.NET Core Identity + JWT
* **Qualidade de Código:** SonarQube Scanner
* **Documentação:** Swagger/OpenAPI

---

## 🏗️ Arquitetura do Sistema
O projeto utiliza uma arquitetura em camadas para garantir a separação de responsabilidades:
* **Controllers:** Gerencia as requisições HTTP e as respostas.
* **Services:** Regras de negócio e integrações (incluindo IA).
* **Repositories:** Interação com o banco de dados.
* **Models:** Entidades do banco de dados.
* **DTOs:** Objetos de transferência de dados.
* **Data:** Contexto de persistência (DbContext).

---

## 🧠 Recursos de Inteligência Artificial
Implementamos a funcionalidade de **Resumo Inteligente de Postagens**. Ao criar um post, o conteúdo é enviado para um serviço de IA que retorna automaticamente:
* **Resumo:** Breve descrição da postagem.
* **Tags:** Palavras-chave relacionadas.
* **Categoria:** Sugestão de classificação.

---

## 🔒 Segurança
* **Autenticação:** JWT (JSON Web Tokens).
* **Criptografia:** Senhas protegidas via `PasswordHasher`.
* **Autorização:** Controle de acesso baseado em roles (perfis de usuário).

---

## 📋 Como Executar o Projeto

### Pré-requisitos
* .NET SDK 8 instalado.
* Banco de dados MySQL configurado.

### Passos
1. Clone este repositório.
2. Configure a string de conexão no `appsettings.json`.
3. Adicione sua chave de API da IA no `appsettings.json`.
4. No terminal, na raiz do projeto, rode:
   ```bash
   dotnet ef database update
   dotnet run
