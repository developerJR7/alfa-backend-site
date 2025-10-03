from fastapi import FastAPI

# Criar a aplicação FastAPI
app = FastAPI()

# Rota de teste
@app.get("/")
def read_root():
    return {"message": "Backend funcionando!"}
