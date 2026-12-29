from pydantic import BaseModel


class PageContent(BaseModel):
    pageNumber: int | None = None
    content: str


class DocumentChunkResponse(BaseModel):
    chunkIndex: int
    pageNumber: int | None = None
    content: str


class DocumentProcessResponse(BaseModel):
    documentId: int
    fileName: str
    totalPages: int | None = None
    totalChunks: int
    chunks: list[DocumentChunkResponse]