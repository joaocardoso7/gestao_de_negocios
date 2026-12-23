# Gestão de Negócios

Projeto de estudo voltado à gestão de um pequeno negócio, com duas partes que **ainda não se comunicam**:

- um programa de terminal em **C** para controle de estoque;
- scripts **SQL (MySQL)** para lançamentos e conciliação financeira.

> 🚧 Em desenvolvimento.

## Funcionalidades

**Programa em C**
- [x] Cadastro e listagem de produtos (até 100, em memória)
- [x] Validação de entrada
- [ ] Busca, inativação e atualização de estoque (iniciadas em `src/estoque.c`, ainda não compilam nem aparecem no menu)
- [ ] Salvar e carregar em arquivo

**Banco de dados**
- [x] Tabelas de clientes, produtos/serviços e lançamentos
- [x] Consultas de divergências, duplicidades, saldo por cliente e itens em aberto
- [x] Procedures de baixa e estorno

## Estrutura

```text
main.c                   programa de estoque
src/estoque.c            funções de estoque (em andamento)
sql/01_schema.sql        banco e tabelas
sql/02_seed.sql          dados de teste
sql/03_conciliacao.sql   consultas de conferência
sql/04_fechamento.sql    procedure de baixa
sql/05_estorno.sql       procedure de estorno
```

## Como executar

Programa em C:

```bash
gcc -Wall -Wextra -o gestao_lojas main.c
./gestao_lojas
```

Banco de dados (MySQL), nesta ordem:

```bash
mysql -u root -p < sql/01_schema.sql
mysql -u root -p < sql/02_seed.sql
mysql -u root -p < sql/04_fechamento.sql
mysql -u root -p < sql/05_estorno.sql
mysql -u root -p < sql/03_conciliacao.sql
```

## Decisões de projeto

- **Preço em centavos (`int`) no C** e **`DECIMAL` no banco**, para não acumular erro de arredondamento.
- **Campo `ativo`** para exclusão lógica.
- **Transações nas procedures:** se a baixa ou o estorno não afetar exatamente um lançamento, há `ROLLBACK` e erro.

## Limitações conhecidas

- Os dados do programa em C se perdem ao fechar.
- Preço digitado com vírgula perde os centavos (`25,50` vira `25,00`); use ponto.

## Autor

**João Vitor Cardoso da Silva**, estudante de Engenharia de Software, Maringá, PR.
