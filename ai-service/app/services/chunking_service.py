from app.schemas.document_schema import (
    PageContent,
    DocumentChunkResponse
)


class ChunkingService:

    def split_text(
        self,
        text: str,
        chunk_size: int = 300,
        overlap: int = 50
    ):

        if chunk_size <= 0:
            raise ValueError(
                "chunk_size phải lớn hơn 0"
            )

        if overlap < 0 or overlap >= chunk_size:
            raise ValueError(
                "overlap không hợp lệ"
            )

        words = text.split()

        chunks = []

        step = chunk_size - overlap

        for i in range(0, len(words), step):

            chunk = words[i:i + chunk_size]

            chunks.append(" ".join(chunk))

            if i + chunk_size >= len(words):
                break

        return chunks


    def process_pages(
        self,
        pages: list[PageContent],
        chunk_size: int = 300,
        overlap: int = 50
    ):

        results = []

        chunk_index = 0

        for page in pages:

            chunks = self.split_text(
                page.content,
                chunk_size,
                overlap
            )

            for content in chunks:

                results.append(
                    DocumentChunkResponse(
                        chunkIndex=chunk_index,
                        pageNumber=page.pageNumber,
                        content=content
                    )
                )

                chunk_index += 1

        return results


chunking_service = ChunkingService()