
# STAGE 1: Build stage
FROM python:3.12-slim AS builder

WORKDIR /app


# Create a virtual environment
RUN python -m venv /opt/venv

# Activate the virtual environment for subsequent commands
ENV PATH="/opt/venv/bin:$PATH"

# Copy dependency list
COPY requirements.txt .

# Install dependencies
RUN --mount=type=cache,target=/root/.cache/pip \
    pip install -r requirements.txt


# STAGE 2: Final stage
FROM python:3.12-slim

RUN useradd -m appuser

USER appuser

WORKDIR /app

# Copy the virtual environment from the builder stage
COPY --from=builder /opt/venv /opt/venv

# Use the copied virtual environment
ENV PATH="/opt/venv/bin:$PATH"

# Copy application code
COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]
