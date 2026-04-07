FROM python:3.9-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN apk add --no-cache \
    build-base \
    postgresql-dev \
    && addgroup -S appgroup \
    && adduser -S appuser -G appgroup \
    && mkdir -p /vol/web/static

COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

COPY . /app

RUN chmod +x /app/entrypoint.sh \
    && chown -R appuser:appgroup /app /vol

USER appuser

EXPOSE 8000

ENTRYPOINT ["/app/entrypoint.sh"]
