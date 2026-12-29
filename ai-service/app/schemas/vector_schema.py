from pydantic import BaseModel, Field


class VectorIndexResponse(BaseModel):
    userId: int
    documentId: int
    totalChunks: int
    chunkIds: list[str]


class VectorSearchRequest(BaseModel):
    userId: int
    documentId: int

    question: str = Field(min_length=1)

    topK: int = Field(
        default=5,
        ge=1,
        le=20
    )


class VectorSearchResult(BaseModel):
    chunkId: str
    documentId: int
    chunkIndex: int
    pageNumber: int | None = None
    content: str
    distance: float


class VectorSearchResponse(BaseModel):
    question: str
    totalResults: int
    results: list[VectorSearchResult]