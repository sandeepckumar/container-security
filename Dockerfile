# Builder Stage
FROM python:3.12-slim AS builder

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir \
    --target=/app/dependencies -r requirements.txt

COPY app.py .

# Runtime Stage
FROM gcr.io/distroless/python3-debian12

WORKDIR /app 

COPY --from=builder /app/app.py .
COPY --from=builder /app/dependencies /app/dependencies

ENV PYTHONPATH=/app/dependencies

USER nonroot

ENTRYPOINT ["python3"]
CMD ["app.py"]
