import fitz
from docx import Document
from io import BytesIO
from pathlib import Path

from app.schemas.document_schema import PageContent


class DocumentService:

    def read_pdf(self, file_bytes: bytes):

        pages = []

        with fitz.open(
            stream=file_bytes,
            filetype="pdf"
        ) as doc:

            for index, page in enumerate(doc):

                content = page.get_text(
                    sort=True
                ).strip()

                if content:
                    pages.append(
                        PageContent(
                            pageNumber=index + 1,
                            content=content
                        )
                    )

            total_pages = len(doc)

        return pages, total_pages


    def read_docx(self, file_bytes: bytes):

        doc = Document(BytesIO(file_bytes))

        content = "\n".join(
            p.text for p in doc.paragraphs
            if p.text.strip()
        )

        pages = [
            PageContent(
                pageNumber=None,
                content=content
            )
        ]

        return pages, None


    def read_txt(self, file_bytes: bytes):

        content = file_bytes.decode("utf-8-sig")

        pages = [
            PageContent(
                pageNumber=None,
                content=content
            )
        ]

        return pages, None


    def read_document(
        self,
        file_name: str,
        file_bytes: bytes
    ):

        extension = Path(file_name).suffix.lower()

        if extension == ".pdf":
            return self.read_pdf(file_bytes)

        elif extension == ".docx":
            return self.read_docx(file_bytes)

        elif extension == ".txt":
            return self.read_txt(file_bytes)

        else:
            raise ValueError(
                "Định dạng file không được hỗ trợ"
            )


document_service = DocumentService()