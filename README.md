# Análise de Vendas de uma Loja de Música com SQL

Projeto de análise de dados feito com **MySQL** e **DBeaver**, usando o banco de exemplo **Chinook** (uma loja de música digital com clientes, faturas, artistas e faixas). O objetivo foi responder perguntas de negócio usando consultas SQL.

## Perguntas respondidas

| # | Pergunta de negócio | Resultado |
|---|---------------------|-----------|
| 1 | Quantos clientes existem por país? | EUA lideram, com 13 clientes |
| 2 | Quais países mais faturam? | EUA (523,06) e Canadá (303,96) |
| 3 | Como o faturamento evoluiu por ano? | Estável entre 2021 e 2025 |
| 4 | Quais os 10 clientes que mais gastaram? | Helena Holý (República Tcheca), com 49,62 |
| 5 | Qual o ticket médio por compra? | 5,65 |
| 6 | Quais os 10 artistas que mais faturam? | Iron Maiden, com 138,60 |
| 7 | Qual o artista que mais fatura em cada gênero? | Metallica (Metal), U2 (Rock), Lost (TV Shows) |

## Principais descobertas

- **Mercado concentrado:** EUA e Canadá respondem por cerca de 35% de todo o faturamento (827,02 de 2.328,60).
- **Brasil em destaque:** o Brasil é o 4º país em faturamento (190,10), com 5 clientes.
- **Faturamento estável:** variou pouco ao longo dos anos, de 449,46 (2021) a 481,45 (2022), o melhor ano.
- **Nenhum cliente domina:** os 10 maiores clientes gastaram entre 42,62 e 49,62 cada, ou seja, a receita é bem distribuída.
- **Rock e Metal lideram:** Iron Maiden, U2, Metallica e Led Zeppelin ocupam os 4 primeiros lugares entre os artistas.
- **Séries de TV também vendem:** "Lost" aparece em 5º lugar geral e é a líder da categoria TV Shows.

## Técnicas de SQL utilizadas

- `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT`
- Funções de agregação: `COUNT`, `SUM`, `AVG`, `ROUND`
- `JOIN` entre até 5 tabelas
- Funções de data e texto: `YEAR`, `CONCAT`
- CTE com `WITH`
- Função de janela: `RANK() OVER (PARTITION BY ...)`

## Resultados

**Clientes por país**
![Consulta 1](Screenshot_1.png)

**Faturamento por país**
![Consulta 2](Screenshot_2.png)

**Faturamento por ano**
![Consulta 3](Screenshot_3.png)

**Top 10 clientes**
![Consulta 4](Screenshot_4.png)

**Ticket médio**
![Consulta 5](Screenshot_5.png)

**Top 10 artistas**
![Consulta 6](Screenshot_6.png)

**Melhor artista por gênero**
![Consulta 7](Screenshot_7.png)

## Como reproduzir

1. Baixe o script do banco Chinook para MySQL: [github.com/lerocha/chinook-database](https://github.com/lerocha/chinook-database)
2. Execute o script no DBeaver para criar o banco.
3. Execute as consultas do arquivo `.sql` deste repositório.

## 👩‍💻 Autora

**Millene Ferreira**, em transição de carreira para Análise de Dados.
Ferramentas: SQL | Pythoon | Power BI | DAX | Tableau

LinkedIn: https://www.linkedin.com/in/millenefoliveira/
