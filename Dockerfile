# hackathon_agi_house - Development Container
# Platform: aarch64 (Unitree robot / Jetson)
FROM python:3.10-slim-bookworm

# Prevent interactive prompts during package installation
ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    git \
    curl \
    wget \
    vim \
    htop \
    jq \
    libssl-dev \
    libffi-dev \
    python3-dev \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy requirements first for better layer caching
COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy project files
COPY . .

# Expose common ports (API, Streamlit, Gradio, Jupyter)
EXPOSE 8000 8501 7860 8888

# Default command - keep container running for development
CMD ["bash"]
