FROM ghcr.io/astral-sh/uv:python3.12-trixie-slim@sha256:a3fdff607889036fef414975e3701d14a2b6734ffec10cbdd5ce60d2b6c8853a

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev

COPY tracker.py ./

ENV DATA_DIR=/data
ENV PYTHONUNBUFFERED=1
VOLUME /data

CMD ["uv", "run", "python", "tracker.py"]
