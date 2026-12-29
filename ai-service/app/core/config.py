import os
from dotenv import load_dotenv

load_dotenv()


class Settings:
    GEMINI_API_KEY = os.getenv("GEMINI_API_KEY")

    GEMINI_MODEL = os.getenv(
        "GEMINI_MODEL",
        "gemini-2.5-flash"
    )

    EMBEDDING_MODEL = os.getenv(
        "EMBEDDING_MODEL",
        "gemini-embedding-001"
    )

    EMBEDDING_DIMENSION = int(
        os.getenv("EMBEDDING_DIMENSION", "768")
    )

    CHROMA_DB_PATH = os.getenv(
        "CHROMA_DB_PATH",
        "./vector_db"
    )

    CHROMA_COLLECTION = os.getenv(
        "CHROMA_COLLECTION",
        "studymate_chunks"
    )


settings = Settings()