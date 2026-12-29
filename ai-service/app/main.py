from fastapi import FastAPI

from app.routers.chat_router import (
    router as chat_router
)

from app.routers.document_router import (
    router as document_router
)

from app.routers.vector_router import (
    router as vector_router
)


app = FastAPI(
    title="StudyMate AI Service",
    description="RAG and AI Service for StudyMate",
    version="1.0.0"
)


app.include_router(chat_router)
app.include_router(document_router)
app.include_router(vector_router)


@app.get("/")
def root():
    return {
        "message": "Welcome to StudyMate AI Service"
    }


@app.get("/health")
def health():
    return {
        "success": True,
        "status": "running"
    }