FROM python:3.9-slim

WORKDIR /app

# Install system dependencies (build tools)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Copy requirements dan install dependencies secara optimal (Docker cache)
COPY fullstack/backend/ai-service/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Salin seluruh repositori ke dalam container agar path relatif model tetap valid
COPY . .

# Set working directory ke subfolder flask
WORKDIR /app/fullstack/backend/ai-service

# Expose port 7860 (Port default wajib untuk Hugging Face Spaces)
EXPOSE 7860

# Jalankan server Flask
CMD ["python", "app.py"]
