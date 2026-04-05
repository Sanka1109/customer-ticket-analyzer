FROM python:3.14-slim

WORKDIR /workspace

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock ./
COPY packages/tickets_shared /workspace/packages/tickets_shared
COPY services/tickets /workspace/services/tickets
COPY services/analyses/pyproject.toml /workspace/services/analyses/pyproject.toml

RUN uv sync --package tickets-service --no-dev --frozen

EXPOSE 8000

CMD ["uv", "run", "--package", "tickets-service", "uvicorn", "tickets.main:app", "--host", "0.0.0.0", "--port", "8000"]
