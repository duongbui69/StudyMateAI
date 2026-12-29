from google import genai
from google.genai import types

from app.core.config import settings

from app.services.vector_service import (
    vector_service
)

from app.schemas.rag_schema import (
    RagRequest,
    RagResponse,
    CitationResponse,
    RagModelOutput
)

from app.prompts.rag_prompt import (
    RAG_SYSTEM_PROMPT,
    build_rag_prompt
)


class RagService:

    def __init__(self):

        self.client = genai.Client(
            api_key=settings.GEMINI_API_KEY
        )

    def build_context(self, chunks):

        contexts = []

        for chunk in chunks:

            context = f"""
sourceId: {chunk.chunkId}
documentId: {chunk.documentId}
chunkIndex: {chunk.chunkIndex}
pageNumber: {chunk.pageNumber}

Nội dung:
{chunk.content}
"""

            contexts.append(context)

        return "\n\n".join(contexts)

    def not_found(
        self,
        request: RagRequest
    ) -> RagResponse:

        return RagResponse(
            userId=request.userId,
            documentId=request.documentId,
            question=request.question,
            answer=(
                "Không tìm thấy thông tin phù hợp "
                "để trả lời câu hỏi trong tài liệu."
            ),
            found=False,
            citations=[]
        )

    def ask(
        self,
        request: RagRequest
    ) -> RagResponse:

        # Bước 1: Tìm kiếm các chunk liên quan

        chunks = vector_service.search(
            user_id=request.userId,
            document_id=request.documentId,
            question=request.question,
            top_k=request.topK
        )

        # Bước 2: Kiểm tra kết quả

        if not chunks:
            return self.not_found(request)

        # Bước 3: Xây dựng ngữ cảnh

        context = self.build_context(chunks)

        # Bước 4: Tạo prompt

        prompt = build_rag_prompt(
            question=request.question,
            context=context
        )

        # Bước 5: Gọi Gemini API

        response = self.client.models.generate_content(
            model=settings.GEMINI_MODEL,
            contents=prompt,
            config=types.GenerateContentConfig(
                system_instruction=RAG_SYSTEM_PROMPT,
                temperature=0.2,
                response_mime_type="application/json",
                response_schema=RagModelOutput
            )
        )

        # Bước 6: Chuyển JSON thành object

        if not response.text:
            raise RuntimeError(
                "Gemini không trả về nội dung"
            )

        result = RagModelOutput.model_validate_json(
            response.text
        )

        # Bước 7: Kiểm tra AI tìm được đáp án không

        if not result.found:
            return self.not_found(request)

        # Bước 8: Lấy các nguồn trích dẫn hợp lệ

        source_ids = set(result.sourceIds)

        citations = []

        for chunk in chunks:

            if chunk.chunkId in source_ids:

                citations.append(
                    CitationResponse(
                        chunkId=chunk.chunkId,
                        documentId=chunk.documentId,
                        chunkIndex=chunk.chunkIndex,
                        pageNumber=chunk.pageNumber,
                        content=chunk.content,
                        distance=chunk.distance
                    )
                )

        # Không chấp nhận câu trả lời thiếu nguồn

        if not citations or not result.answer.strip():
            return self.not_found(request)

        # Bước 9: Trả kết quả

        return RagResponse(
            userId=request.userId,
            documentId=request.documentId,
            question=request.question,
            answer=result.answer,
            found=True,
            citations=citations
        )


rag_service = RagService()