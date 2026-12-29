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

from app.schemas.document_schema import (
    DocumentProcessResponse
)


router = APIRouter(
    prefix="/api/v1/documents",
    tags=["Documents"]
)


@router.post(
    "/process",
    response_model=DocumentProcessResponse
)
def process_document(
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

        pages, total_pages = (
            document_service.read_document(
                file.filename,
                file_bytes
            )
        )

        chunks = chunking_service.process_pages(
            pages,
            chunk_size=300,
            overlap=50
        )

        if not chunks:
            raise HTTPException(
                status_code=422,
                detail="Không đọc được nội dung tài liệu"
            )

        return DocumentProcessResponse(
            documentId=documentId,
            fileName=file.filename,
            totalPages=total_pages,
            totalChunks=len(chunks),
            chunks=chunks
        )

    except HTTPException:
        raise

    except ValueError as e:
        raise HTTPException(
            status_code=400,
            detail=str(e)
        )

    except Exception:
        raise HTTPException(
            status_code=500,
            detail="Lỗi xử lý tài liệu"
        )