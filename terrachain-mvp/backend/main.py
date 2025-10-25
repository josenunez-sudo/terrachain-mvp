from fastapi import FastAPI
from app.api import routes
app = FastAPI(title="TerraChain MVP API", version="0.1.0")
app.include_router(routes.router)
@app.get("/health")
def health(): return {"ok": True}
