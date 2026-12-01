FROM debian:bookworm-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    libc6-dev \
    make \
    git \
    ca-certificates \
    python3 \
    python3-venv \
    && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/gcovr \
    && /opt/gcovr/bin/pip install --no-cache-dir gcovr==8.8

ENV PATH="/opt/gcovr/bin:${PATH}"

RUN git clone --depth 1 --branch v2.7.0 \
    https://github.com/ThrowTheSwitch/Unity.git /opt/unity

WORKDIR /workspace

CMD ["make", "ci", "UNITY_DIR=/opt/unity/src", "GCOVR=gcovr"]
