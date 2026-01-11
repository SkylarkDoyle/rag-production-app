FROM python:3.11-slim

WORKDIR /app

# Install uv for fast dependency management
RUN pip install uv

# Copy dependency files
COPY pyproject.toml uv.lock ./

# Install dependencies using uv
RUN uv sync --frozen

# Copy the rest of the application
COPY . .

# Expose ports for FastAPI (8000), Streamlit (8501), Inngest (8288), and Qdrant (6333 - technically external but good to document)
EXPOSE 8000 8501 8288

# Command to run via a supervisor or script. 
# Since we have multiple services (FastAPI, Streamlit, Inngest), we'd typically use docker-compose
# But for a single Dockerfile, we'll default to just a shell or one service.
# Ideally, use docker-compose.
CMD ["bash"]
