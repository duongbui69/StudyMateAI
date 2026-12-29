from google import genai
from google.genai import types

from app.core.config import settings


class EmbeddingService:

    def __init__(self):
        self.client = genai.Client(
            api_key=settings.GEMINI_API_KEY
        )

    def embed_documents(
        self,
        texts: list[str]
    ) -> list[list[float]]:

        vectors = []

        batch_size = 20

        for i in range(0, len(texts), batch_size):

            batch = texts[i:i + batch_size]

            response = self.client.models.embed_content(
                model=settings.EMBEDDING_MODEL,
                contents=batch,
                config=types.EmbedContentConfig(
                    task_type="RETRIEVAL_DOCUMENT",
                    output_dimensionality=(
                        settings.EMBEDDING_DIMENSION
                    )
                )
            )

            vectors.extend(
                item.values
                for item in response.embeddings
            )

        return vectors

    def embed_query(
        self,
        question: str
    ) -> list[float]:

        response = self.client.models.embed_content(
            model=settings.EMBEDDING_MODEL,
            contents=question,
            config=types.EmbedContentConfig(
                task_type="RETRIEVAL_QUERY",
                output_dimensionality=(
                    settings.EMBEDDING_DIMENSION
                )
            )
        )

        return response.embeddings[0].values


embedding_service = EmbeddingService()