from pydantic import BaseModel, Field


class RagRequest(BaseModel):
    userId: int
    documentId: int

    question: str = Field(min_length=1)

    topK: int = Field(
        default=5,
        ge=1,
        le=20
    )


class CitationResponse(BaseModel):
    chunkId: str
    documentId: int
    chunkIndex: int
    pageNumber: int | None = None
    content: str
    distance: float


class RagResponse(BaseModel):
    userId: int
    documentId: int
    question: str
    answer: str
    found: bool
    citations: list[CitationResponse]


class RagModelOutput(BaseModel):
    answer: str
    found: bool
    sourceIds: list[str]