FROM python:3.11-slim

WORKDIR /app

# Copiar e instalar dependências
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar pasta app
COPY app ./app

# Expor porta
EXPOSE 8000

# Rodar backend
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
