# Local RAG Production App Setup

This project uses Docker Compose to run the full stack: FastAPI backend, Streamlit frontend, Qdrant vector database, and the Inngest Dev Server.

## Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running.
- A Google Gemini API Key.

## Setup Instructions

1.  **Environment Variables**:
    Ensure you have a `.env` file in the root directory with your API key:

    ```env
    GEMINI_API_KEY=your_actual_api_key_here
    ```

2.  **Start the Services**:
    Run the following command in your terminal:

    ```bash
    docker-compose up --build
    ```

3.  **Access the Applications**:

    - **Streamlit UI**: [http://localhost:8501](http://localhost:8501)

      - Upload PDFs here.
      - Ask questions about your PDFs.

    - **Inngest Dev Server**: [http://localhost:8288](http://localhost:8288)

      - View event flows, function executions, and logs.

    - **FastAPI Backend**: [http://localhost:8000/docs](http://localhost:8000/docs)

      - API documentation (Swagger UI).

    - **Qdrant Dashboard**: [http://localhost:6333/dashboard](http://localhost:6333/dashboard) (if enabled in image)

## Architecture

- **FastAPI (`main.py`)**: Handles Inngest function registration and API endpoints.
- **Streamlit (`streamlit_app.py`)**: User interface for file uploads and querying.
- **Inngest**: Orchestrates background jobs (ingestion, embedding, LLM inference).
- **Qdrant**: Stores vector embeddings for semantic search.
- **Google Gemini**: Provides the Embedding model (`text-embedding-004`) and LLM (`gemini-2.5-flash`).

## Troubleshooting

- If the Inngest server can't connect to the app, ensure the `app` service is fully ready before Inngest tries to register functions. The `docker-compose` is set to have Inngest depend on App, but sometimes a retry is needed.
- To stop all services: `docker-compose down`.
