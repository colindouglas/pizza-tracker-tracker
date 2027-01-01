FROM ghcr.io/astral-sh/uv:python3.12-trixie-slim@sha256:fd279291e8bc9a27f105c097ecb4827625ef874b142a214bad13304dbeaaab91

WORKDIR /app

COPY pyproject.toml uv.lock ./
RUN uv sync --frozen --no-dev

COPY tracker.py ./

ENV DATA_DIR=/data
ENV PYTHONUNBUFFERED=1
VOLUME /data

CMD ["uv", "run", "python", "tracker.py"]
