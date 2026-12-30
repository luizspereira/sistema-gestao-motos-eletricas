# 🏍️ Sistema Inteligente de Gestão de Estoque e Vendas de Motos Elétricas

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-18-336791?logo=postgresql&logoColor=white) ![SQL](https://img.shields.io/badge/Linguagem-SQL-blue) ![Status](https://img.shields.io/badge/Status-Em%20desenvolvimento-yellow)

## 📌 Sobre o projeto

Projeto de banco de dados relacional para apoiar a gestão de estoque e vendas de motos elétricas. Desenvolvido com **PostgreSQL 18** e administrado pelo **pgAdmin 4**, permite cadastrar produtos e clientes, registrar vendas e acompanhar quantidades disponíveis.

Este repositório documenta uma versão inicial funcional do banco de dados. A automação completa das vendas, os relatórios gerenciais e uma interface visual estão planejados para as próximas versões.

## 🎯 Objetivos

- Organizar informações de motos elétricas em estoque.
- Manter um cadastro de clientes.
- Registrar vendas e os respectivos itens.
- Relacionar clientes, vendas e produtos por chaves estrangeiras.
- Controlar a saída de produtos do estoque com operações SQL transacionais.

## 🛠️ Tecnologias

- **PostgreSQL 18:** banco de dados relacional.
- **pgAdmin 4:** administração e execução de consultas.
- **SQL / PL/pgSQL:** definição de tabelas, consultas e transações.
- **GitHub:** versionamento e documentação.

## 🗃️ Estrutura do banco de dados

Banco utilizado: `sistema_gestao_motos_eletricas`

| Tabela | Finalidade |
|---|---|
| `estoque_motos_eletricas` | Armazena motos, marcas, modelos, especificações, preços e quantidades. |
| `clientes` | Armazena informações de cadastro dos clientes. |
| `vendas` | Registra cada venda, cliente, data, valor total e status. |
| `itens_venda` | Registra quais motos e quantidades fazem parte de cada venda. |

### Relacionamentos

- `vendas.id_cliente` → `clientes.id_cliente`
- `itens_venda.id_venda` → `vendas.id_venda`
- `itens_venda.id_moto` → `estoque_motos_eletricas.id`

## ✅ Funcionalidades implementadas

- [x] Cadastro e consulta de motos elétricas.
- [x] Cadastro e consulta de clientes.
- [x] Criação de tabelas de vendas e itens de venda.
- [x] Relacionamentos por chaves estrangeiras.
- [x] Simulação de venda com registro de itens.
- [x] Baixa de estoque na mesma transação da venda.
- [x] Exportação do banco em arquivo SQL.

> **Nota:** A primeira venda foi simulada com dados fictícios. O fluxo transacional foi executado manualmente em SQL; ainda não há uma rotina geral automatizada para todas as vendas.

## 🔎 Exemplos de consultas SQL

### Consultar motos disponíveis

```sql
SELECT id, modelo, marca, preco, quantidade
FROM estoque_motos_eletricas
WHERE quantidade > 0
ORDER BY modelo;
```

### Identificar estoque baixo

```sql
SELECT modelo, marca, quantidade
FROM estoque_motos_eletricas
WHERE quantidade <= 3
ORDER BY quantidade;
```

### Consultar vendas com clientes e produtos

```sql
SELECT
    v.id_venda,
    c.nome AS cliente,
    m.modelo AS moto,
    iv.quantidade,
    iv.preco_unitario,
    v.valor_total,
    v.status
FROM vendas v
JOIN clientes c ON c.id_cliente = v.id_cliente
JOIN itens_venda iv ON iv.id_venda = v.id_venda
JOIN estoque_motos_eletricas m ON m.id = iv.id_moto
ORDER BY v.id_venda DESC;
```

## ▶️ Como executar o projeto

1. Instale o **PostgreSQL** e o **pgAdmin 4**.
2. Crie um banco vazio chamado `sistema_gestao_motos_eletricas`.
3. Abra o **Query Tool** conectado a esse banco.
4. Abra o arquivo SQL disponibilizado neste repositório (`Sistema_Gestao_Motos_Eletricas.sql`) e confira seu conteúdo antes da execução.
5. Execute o script, caso ele contenha instruções SQL de criação e inserção de dados compatíveis com um banco vazio.
6. Verifique as tabelas em `Schemas > public > Tables`.
7. Teste as consultas apresentadas acima.

**Atenção:** Se o arquivo exportado incluir comandos para criar ou conectar a outro banco, ajuste a execução conforme o conteúdo do script. Não execute scripts de restauração sobre bancos com dados importantes sem realizar backup.

## 🗺️ Próximas melhorias

- [ ] Criar uma função para automatizar o registro de vendas e a baixa de estoque.
- [ ] Validar disponibilidade de produtos antes de cada venda.
- [ ] Implementar relatórios de faturamento, vendas e estoque baixo.
- [ ] Desenvolver um painel visual para gestão de clientes, motos e vendas.
- [ ] Adicionar testes e documentação técnica do esquema.

## 👨‍💻 Autor

Desenvolvido por **Luiz Pereira**.

GitHub: [@luizspereira](https://github.com/luizspereira)

---

⭐ Projeto em evolução, com foco em prática de SQL, modelagem relacional e gestão comercial.


