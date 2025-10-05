# Copyright 2024 Google LLC
# Licensed under the Apache License, Version 2.0

FROM python:3.12.8-slim AS base

# Install system dependencies for psycopg (PostgreSQL driver)
RUN apt-get update && \
    apt-get install -y --no-install-recommends gcc libpq-dev && \
    rm -rf /var/lib/apt/lists/*

WORKDIR /shoppingassistantservice

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy service source code
COPY . .

# Set defaults
ENV PYTHONUNBUFFERED=1
ENV PORT=8080

EXPOSE 8080

ENTRYPOINT ["python", "shoppingassistantservice.py"]
