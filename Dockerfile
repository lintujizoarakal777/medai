# Use official Python image (3.10 or 3.11)
FROM python:3.10

# Set working directory
WORKDIR /app

# Copy requirement file first (for caching)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy rest of your codebase
COPY . .

# Expose FastAPI port
EXPOSE 8000

# Default start command (for testing)
CMD ["uvicorn", "src.api.main:app", "--host", "0.0.0.0", "--port", "8000"]
