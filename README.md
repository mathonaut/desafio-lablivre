# Desafio LabLivre – Engenharia de Dados

Este repositório contém a solução completa para o Desafio Avaliativo do LabLivre, desenvolvido em Python e executado em um ambiente totalmente containerizado com Docker. O objetivo é demonstrar a construção de um pipeline de dados completo, desde a extração via API até o armazenamento, tratamento e análise exploratória em um notebook.

---

## Estrutura do Projeto

```bash
.
├── .env
├── .env-example
├── Dockerfile
├── README.md
├── docker-compose.yaml
│
├── notebooks
│ ├── data
│ │ ├── raw
│ │ │ └── projects_raw.parquet
│ │ └── silver
│ └── solucao_desafioLabLivre_MatheusHenriqueDosSantos.ipynb
│
├── postgres
│ └── init_db.sql
│
└── pyproject.toml
```

---

## Setup do Ambiente

### Pré-requisitos

- Docker e Docker Compose instalados;
- Conexão com a Internet (para baixar imagens e acessar a API);

## Clone o repositório

### Configure as variáveis de ambiente

Copie o arquivo `.env-example` e renomeie para `.env`:

```bash
cp .env-example .env

```

Edite conforme abaixo:

```bash
POSTGRES_USER=admin
POSTGRES_PASSWORD=admin
POSTGRES_DB=lablivre_db
POSTGRES_HOST=postgres
POSTGRES_PORT=5432

PGADMIN_DEFAULT_EMAIL=admin@admin.com
PGADMIN_DEFAULT_PASSWORD=admin
```

## Execução com Docker

### Build e Inicialização

```bash
docker compose up -d --build
```

### Serviços Disponíveis

| Serviço    | Porta / URL de Acesso                          | Descrição                                                               |
| ---------- | ---------------------------------------------- | ----------------------------------------------------------------------- |
| PostgreSQL | `localhost:5432`                               | Banco de dados relacional onde a tabela `silver.projects` é armazenada. |
| PgAdmin    | [http://localhost:5050](http://localhost:5050) | Interface web para gerenciar o banco PostgreSQL. Login via `.env`.      |
| JupyterLab | [http://localhost:8888](http://localhost:8888) | Ambiente interativo para execução do notebook e análise exploratória.   |
