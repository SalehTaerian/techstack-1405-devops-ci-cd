# Stage 1: Builder
FROM python:3.12-slim AS builder

WORKDIR /build
COPY requirements.txt .
RUN pip install --no-cache-dir --user -r requirements.txt

# Stage 2: Runtime
FROM python:3.12-slim AS runtime

WORKDIR /app

# Pass build-time version argument and persist as runtime environment variable
ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION}

# Copy installed dependencies from builder stage
COPY --from=builder /root/.local /root/.local
ENV PATH=/root/.local/bin:$PATH
ENV PYTHONUNBUFFERED=1

COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]
