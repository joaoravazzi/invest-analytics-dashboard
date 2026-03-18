import yfinance as yf
import pandas as pd
import os
from dotenv import load_dotenv
from sqlalchemy import create_engine

# Carregar credenciais do arquivo .env
load_dotenv()

user = os.getenv('DB_USER')
password = os.getenv('DB_PASSWORD')
host = os.getenv('DB_HOST')
db = os.getenv('DB_NAME')

# Configurar os ativos 
ativos = [
    'VALE3.SA', 'PETR4.SA', 'ITUB4.SA', 'BBDC4.SA', 'WEGE3.SA', 
    'MGLU3.SA', 'ABEV3.SA', 'B3SA3.SA', 'RENT3.SA', '^BVSP'
]
data_inicio = "2023-01-01"

# Extração com correção para evitar o KeyError
print("Buscando dados no Yahoo Finance...")
# auto_adjust=True garante que o 'Close' já seja o valor ajustado
dados_brutos = yf.download(ativos, start=data_inicio, auto_adjust=True)

# Selecionamos apenas os preços de fechamento
dados = dados_brutos['Close']

# Limpeza e Transformação para formato 'Long'
dados = dados.dropna()
dados_reset = dados.reset_index()
dados_longo = dados_reset.melt(id_vars='Date', var_name='Ticker', value_name='Preco')

# Envio para o MySQL
try:
    # Criar motor de conexão
    engine = create_engine(f'mysql+mysqlconnector://{user}:{password}@{host}/{db}')
    
    print("Enviando dados para o banco de dados...")
    # 'replace' substitui a tabela se ela já existir, garantindo dados novos
    dados_longo.to_sql('precos_ativos', con=engine, if_exists='replace', index=False)
    
    print("✨ Sucesso! Dados carregados no MySQL.")
    print(f"Total de registros: {len(dados_longo)}")

except Exception as e:
    print(f"❌ Erro na conexão ou envio: {e}")