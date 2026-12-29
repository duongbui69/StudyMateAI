import logging

from fastapi import APIRouter, HTTPException

from app.schemas.rag_schema import (
    RagRequest,
    RagResponse
)

from app.services.rag_service import (
    rag_service
)


logger = logging.getLogger(__name__)


router = APIRouter(
    prefix="/api/v1/rag",
    tags=["RAG"]
)


@router.post(
    "/ask",
    response_model=RagResponse
)
def ask_document(request: RagRequest):

    try:

        return rag_service.ask(request)

    except Exception:

        logger.exception(
            "Lỗi xử lý câu hỏi RAG"
        )

        raise HTTPException(
            status_code=500,
            detail="Lỗi xử lý câu hỏi RAG"
        )