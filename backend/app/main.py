from fastapi import FastAPI
from app.routes import tasks, approvals

app = FastAPI(title="Upward MIST API", version="0.1.0")
app.include_router(tasks.router, prefix="/api/v1")
app.include_router(approvals.router, prefix="/api/v1")

@app.get("/health")
def health():
    return {"status": "ok", "stage": "P0 skeleton"}
