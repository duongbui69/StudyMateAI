import logging

from fastapi import (
    APIRouter,
    UploadFile,
    File,
    Form,
    HTTPException
)

from app.services.document_service import (
    document_service
)

from app.services.chunking_service import (
    chunking_service
)

from app.services.vector_service import (
    vector_service
)

from app.schemas.vector_schema import (
    VectorIndexResponse,
    VectorSearchRequest,
    VectorSearchResponse
)


logger = logging.getLogger(__name__)

router = APIRouter(
    prefix="/api/v1/vectors",
    tags=["Vectors"]
)


@router.post(
    "/index",
    response_model=VectorIndexResponse
)
def index_document(
    userId: int = Form(...),
    documentId: int = Form(...),
    file: UploadFile = File(...)
):

    try:

        file_bytes = file.file.read(
            20 * 1024 * 1024 + 1
        )

        if len(file_bytes) > 20 * 1024 * 1024:
            raise HTTPException(
                status_code=413,
                detail="File vượt quá 20 MB"
            )

        pages, _ = document_service.read_document(
            file.filename,
            file_bytes
        )

        chunks = chunking_service.process_pages(
            pages
        )

        if not chunks:
            raise HTTPException(
                status_code=422,
                detail="Không đọc được tài liệu"
            )

        ids = vector_service.add_chunks(
            user_id=userId,
            document_id=documentId,
            chunks=chunks
        )

        return VectorIndexResponse(
            userId=userId,
            documentId=documentId,
            totalChunks=len(ids),
            chunkIds=ids
        )

    except HTTPException:
        raise

    except ValueError as e:
        raise HTTPException(
            status_code=400,
            detail=str(e)
        )

    except Exception:
        logger.exception("Lỗi index tài liệu")

        raise HTTPException(
            status_code=500,
            detail="Lỗi tạo hoặc lưu vector"
        )


@router.post(
    "/search",
    response_model=VectorSearchResponse
)
def search_vectors(
    request: VectorSearchRequest
):

    try:

        results = vector_service.search(
            user_id=request.userId,
            document_id=request.documentId,
            question=request.question,
            top_k=request.topK
        )

        return VectorSearchResponse(
            question=request.question,
            totalResults=len(results),
            results=results
        )

    except Exception:
        logger.exception("Lỗi tìm kiếm vector")

        raise HTTPException(
            status_code=500,
            detail="Lỗi tìm kiếm vector"
        )


@router.delete("/{documentId}")
def delete_vectors(
    documentId: int,
    userId: int
):

    vector_service.delete_document(
        user_id=userId,
        document_id=documentId
    )

    return {
        "success": True,
        "message": "Đã xóa vector tài liệu"
    }