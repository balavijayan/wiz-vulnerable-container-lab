
# Intentionally outdated base image for security testing
FROM python:3.8-slim-buster

WORKDIR /app

# Copy application files
COPY requirements.txt .
COPY app/ ./app/

# Install old dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Intentionally runs as root for container security testing
USER root

EXPOSE 5000

CMD ["python", "app/app.py"]
