import chromadb

from app.core.config import settings

from app.services.embedding_service import (
    embedding_service
)

from app.schemas.document_schema import (
    DocumentChunkResponse
)

from app.schemas.vector_schema import (
    VectorSearchResult
)


class VectorService:

    def __init__(self):

        self.client = chromadb.PersistentClient(
            path=settings.CHROMA_DB_PATH
        )

        self.collection = (
            self.client.get_or_create_collection(
                name=settings.CHROMA_COLLECTION,
                embedding_function=None,
                metadata={
                    "hnsw:space": "cosine"
                }
            )
        )

    def document_filter(
        self,
        user_id: int,
        document_id: int
    ):

        return {
            "$and": [
                {"userId": {"$eq": user_id}},
                {"documentId": {"$eq": document_id}}
            ]
        }

    def add_chunks(
        self,
        user_id: int,
        document_id: int,
        chunks: list[DocumentChunkResponse]
    ):

        if not chunks:
            raise ValueError("Không có chunk để lưu")

        documents = [
            chunk.content for chunk in chunks
        ]

        embeddings = (
            embedding_service.embed_documents(
                documents
            )
        )

        ids = []
        metadatas = []

        for chunk in chunks:

            chunk_id = (
                f"{user_id}_{document_id}_"
                f"{chunk.chunkIndex}"
            )

            ids.append(chunk_id)

            metadatas.append({
                "userId": user_id,
                "documentId": document_id,
                "chunkIndex": chunk.chunkIndex,
                "pageNumber": chunk.pageNumber or 0
            })

        old_data = self.collection.get(
            where=self.document_filter(
                user_id,
                document_id
            )
        )

        self.collection.upsert(
            ids=ids,
            documents=documents,
            embeddings=embeddings,
            metadatas=metadatas
        )

        new_ids = set(ids)

        stale_ids = [
            item_id for item_id in old_data["ids"]
            if item_id not in new_ids
        ]

        if stale_ids:
            self.collection.delete(ids=stale_ids)

        return ids

    def search(
        self,
        user_id: int,
        document_id: int,
        question: str,
        top_k: int = 5
    ):

        if self.collection.count() == 0:
            return []

        query_vector = (
            embedding_service.embed_query(question)
        )

        response = self.collection.query(
            query_embeddings=[query_vector],
            n_results=min(
                top_k,
                self.collection.count()
            ),
            where=self.document_filter(
                user_id,
                document_id
            ),
            include=[
                "documents",
                "metadatas",
                "distances"
            ]
        )

        results = []

        for index, chunk_id in enumerate(
            response["ids"][0]
        ):

            metadata = (
                response["metadatas"][0][index]
            )

            results.append(
                VectorSearchResult(
                    chunkId=chunk_id,
                    documentId=metadata["documentId"],
                    chunkIndex=metadata["chunkIndex"],
                    pageNumber=(
                        metadata["pageNumber"] or None
                    ),
                    content=(
                        response["documents"][0][index]
                    ),
                    distance=(
                        response["distances"][0][index]
                    )
                )
            )

        return results

    def delete_document(
        self,
        user_id: int,
        document_id: int
    ):

        self.collection.delete(
            where=self.document_filter(
                user_id,
                document_id
            )
        )


vector_service = VectorService()