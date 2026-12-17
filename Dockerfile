FROM python:3.12-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV DATA=/data
ENV REDIS_URL=redis://redis:6379

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY shared/ ./
COPY gateway/ ./
COPY shard/ ./
COPY worker/ ./
COPY database/ ./
COPY frontend/ ./

COPY scripts/ ./scripts/
COPY tests/ ./tests/

RUN mkdir -p /data

EXPOSE 8000