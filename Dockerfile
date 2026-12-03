# Use Python slim image for ARM architecture (Raspberry Pi)
FROM python:3.9-slim

# Set working directory
WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the EdgeNet package
COPY EdgeNet/ ./EdgeNet/

# Copy dataset (excluding validate.py as requested)
COPY hdc_dtaset/ ./hdc_dtaset/

# Copy test file
COPY test.py .

# Install EdgeNet package in development mode
RUN cd EdgeNet && pip install -e .

# Expose port for potential web interface
EXPOSE 8000

# Default command to run experiments
CMD ["python", "EdgeNet/experiments/test_iris.py"]