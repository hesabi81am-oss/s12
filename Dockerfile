# syntax=docker/dockerfile:1.7
# Railway production image: runtime-only and intentionally lightweight.
# The full test/coverage/static-analysis image is Dockerfile.quality and runs in CI.
ARG PYTHON_IMAGE=python:3.12.13-slim-bookworm
FROM ${PYTHON_IMAGE} AS runtime

ARG PIP_VERSION=25.1.1
ARG SETUPTOOLS_VERSION=80.9.0
ARG WHEEL_VERSION=0.45.1
ARG REQUIRE_HASH_LOCK=0

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONPATH=/app \
    PIP_NO_CACHE_DIR=1 \
    PIP_DISABLE_PIP_VERSION_CHECK=1 \
    PIP_DEFAULT_TIMEOUT=120 \
    TZ=Asia/Tehran

WORKDIR /app

RUN apt-get update \
    && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
        ca-certificates \
        fonts-dejavu-core \
        gosu \
        tzdata \
    && rm -rf /var/lib/apt/lists/* \
    && addgroup --system sentinel \
    && adduser --system --ingroup sentinel sentinel

COPY requirements.lock.txt DEPENDENCY_LOCK_STATUS.json ./
RUN python -m pip install --retries 5 --timeout 120 \
        "pip==${PIP_VERSION}" \
        "setuptools==${SETUPTOOLS_VERSION}" \
        "wheel==${WHEEL_VERSION}" \
    && if [ "${REQUIRE_HASH_LOCK}" = "1" ]; then \
         python -m pip install --retries 5 --timeout 120 --require-hashes -r requirements.lock.txt; \
       else \
         python -m pip install --retries 5 --timeout 120 -r requirements.lock.txt; \
       fi \
    && python -m pip check

# Restore only the source-bound runtime bundle. This keeps Railway's build
# context small and prevents the full CI suite from exhausting build workers.
COPY sentinel_runtime.zip sentinel_runtime.zip.sha256 restore_runtime.py ./
COPY QUALITY_PROOF.json RELEASE_MANIFEST.json VERSION ./
COPY railway.toml Procfile .dockerignore ./

RUN python /app/restore_runtime.py --target /app --bundle /app/sentinel_runtime.zip \
    && python -m compileall -q \
        /app/main.py /app/bot.py /app/config.py /app/bot_runtime /app/core \
        /app/modules /app/services /app/repositories /app/handlers /app/jobs /app/ui \
    && python /app/scripts/release_gate.py --runtime-build \
    && python /app/main.py --check

RUN mkdir -p /app/data/backups /app/logs \
    && chmod 0755 /app/scripts/docker-entrypoint.sh \
    && ln -sf /app/scripts/docker-entrypoint.sh /usr/local/bin/sentinel-entrypoint \
    && chown -R sentinel:sentinel /app

ENTRYPOINT ["/usr/local/bin/sentinel-entrypoint"]

HEALTHCHECK --interval=30s --timeout=10s --start-period=90s --retries=5 \
  CMD ["python", "scripts/healthcheck.py", "--max-age", "240"]

CMD ["python", "main.py"]
