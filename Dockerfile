# Qubeessaa AI — HuggingFace Spaces Docker Image
# Port: 7860 (HuggingFace Spaces standard)
# ML model (torch/transformers) is NOT installed by default.
# Set USE_ML=false (already the default) — statistical spell checker is fully functional.
# To enable ML: install requirements-ml.txt and set USE_ML=true

FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Install system dependencies (gcc needed for lxml build)
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Copy lean requirements first (better Docker layer caching)
COPY requirements.txt .

# Install base Python dependencies (~350 MB, no torch)
RUN pip install --no-cache-dir -r requirements.txt

# Copy application code
COPY . .

# HuggingFace Spaces runs as a non-root user — ensure files are readable
RUN chmod -R 755 /app

# Expose HuggingFace Spaces standard port
EXPOSE 7860

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD python -c "import urllib.request; urllib.request.urlopen('http://localhost:7860/health')"

# Start the app — USE_ML defaults to false (set to true in Space settings to enable transformer)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "7860"]
