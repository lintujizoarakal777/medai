# Use official Python image (3.10 or 3.11)
FROM python:3.10-slim

# Set working directory inside the container
WORKDIR /app

# Copy requirement file first (for caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy entire project
COPY . .

# Set PYTHONPATH to include /app (so "src" is recognized)
ENV PYTHONPATH=/app

# Expose FastAPI port
EXPOSE 8000

# Default start command
CMD ["uvicorn", "src.api.main:app", "--host", "0.0.0.0", "--port", "8000"]
