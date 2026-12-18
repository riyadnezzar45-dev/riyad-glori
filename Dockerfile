FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    PORT=8080

WORKDIR /app

# Copy the repository in one step. Do not use a separate COPY requirements.txt:
# that fails when Railway's build context/root directory is misconfigured.
COPY . /app

# Use the project's requirements file; create a dependency fallback only if
# the file was omitted from the build context.
RUN if [ ! -s /app/requirements.txt ]; then \
      printf '%s\\n' \
        'aiohttp==3.9.5' \
        'httpx==0.27.0' \
        'requests==2.31.0' \
        'pycryptodome==3.20.0' \
        'protobuf==7.35.1' \
        'colorama==0.4.6' \
        'google-play-scraper==1.2.4' \
        'urllib3==2.2.1' \
        'protobuf-decoder==0.3.0' \
        'uvloop==0.22.1' > /app/requirements.txt; \
    fi \
    && python -m pip install --upgrade pip \
    && python -m pip install -r /app/requirements.txt \
    && python -c "import aiohttp, httpx, requests, Crypto, google.protobuf; import JXEFF_pb2, JXETeam_pb2, thunderFF_pb2, StartMatch_pb2, reqClan_pb2, infoClan_pb2; print('Dependency and protobuf import checks passed')"

EXPOSE 8080
CMD ["python", "app.py"]
