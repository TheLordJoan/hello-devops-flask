FROM python:3.11-slim

# Avoid prompts from apt
ENV DEBIAN_FRONTEND=noninteractive         PYTHONDONTWRITEBYTECODE=1         PYTHONUNBUFFERED=1         PIP_NO_CACHE_DIR=1

WORKDIR /app

# Install system deps (optional minimal)
RUN apt-get update && apt-get install -y --no-install-recommends         ca-certificates curl &&         rm -rf /var/lib/apt/lists/*

# Install Python deps
COPY requirements.txt /app/requirements.txt
RUN pip install -r requirements.txt

# Copy code
COPY . /app

# Runtime env
ENV PORT=8080

EXPOSE 8080

# Start with gunicorn in containers
CMD ["gunicorn", "-w", "2", "-b", "0.0.0.0:8080", "app:app"]
