# 📈 Invest Analytics Dashboard

Este repositório contém uma solução **End-to-End** de inteligência de dados voltada para o mercado financeiro. O projeto automatiza desde a coleta de dados de ativos até a visualização estratégica de performance.

## 💡 Sobre o Projeto

O objetivo principal é monitorar a rentabilidade de uma carteira composta por **PETR4, VALE3 e ITUB4**, comparando o desempenho acumulado com o **Ibovespa**. A solução resolve o desafio de consolidar dados de diferentes fontes em um ambiente único e visual.

## 🛠️ Tecnologias Utilizadas

* **Python 🐍**: Automação da extração de dados históricos e cotações atuais (via API/Yahoo Finance).
 ```python
import pandas as pd
import yfinance as yf

# Exemplo de extração de dados
data = yf.download("PETR4.SA", start="2023-01-01")
```
* **SQL 🔍**: Modelagem e estruturação dos dados, garantindo integridade para o consumo.

```sql
CREATE TABLE Cotacoes (
    ID INT PRIMARY KEY,
    Data DATE,
    Ticker VARCHAR(10),
    PrecoFechamento DECIMAL(10, 2)
);
```
* **Power BI 📊**: Criação de dashboard interativo com cálculos de rentabilidade real e benchmarks.

## 📊 Demonstração

<img width="1413" height="809" alt="imagempbi" src="https://github.com/user-attachments/assets/392d3772-216c-4e53-9c41-9058c689a0c8" />


## 🚀 Como Executar

1. **Banco de Dados**: Execute o script `investimento.sql` para criar a estrutura necessária.
2. **Extração**: Rode o `main.py` para alimentar o banco com os dados mais recentes.
3. **Visualização**: Abra o `invest.pbix` no Power BI Desktop para explorar o relatório.

---
*Desenvolvido por João Victor Ravazzi Ferretti*
