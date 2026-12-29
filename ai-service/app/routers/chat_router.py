from fastapi import APIRouter, HTTPException

from app.schemas.chat_schema import (
    ChatRequest,
    ChatResponse
)

from app.services.llm_service import llm_service


router = APIRouter(
    prefix="/api/v1/chat",
    tags=["Chat"]
)


@router.post("", response_model=ChatResponse)
def chat(request: ChatRequest):

    try:
        answer = llm_service.generate(
            request.question
        )

        return ChatResponse(answer=answer)

    except Exception:
        raise HTTPException(
            status_code=502,
            detail="Không thể nhận phản hồi từ Gemini"
        )