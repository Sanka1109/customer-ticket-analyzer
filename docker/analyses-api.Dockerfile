FROM python:3.14-slim

WORKDIR /workspace

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock ./
COPY packages/tickets_shared /workspace/packages/tickets_shared
COPY services/tickets/pyproject.toml /workspace/services/tickets/pyproject.toml
COPY services/analyses /workspace/services/analyses

RUN uv sync --package analyses-service --no-dev --frozen

EXPOSE 8001

CMD ["uv", "run", "--package", "analyses-service", "uvicorn", "analyses.main:app", "--host", "0.0.0.0", "--port", "8001"]
