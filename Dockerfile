# ========================
# Builder stage (Ubuntu/Debian-based)
# ========================
FROM golang:1.26-bookworm AS builder

WORKDIR /app

# Install build dependencies + fonts (Debian packages)
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash \
    rsync \
    gcc \
    libc6-dev \
    fontconfig \
    fonts-dejavu-core \
    fonts-noto-core \
    fonts-noto-cjk \
    fonts-wqy-zenhei \
    fonts-symbola \
    fonts-motoya-l-cedar \
    fonts-lexi-gulim \
    && rm -rf /var/lib/apt/lists/*

# Cache Go modules
COPY ./wttr.in/go.mod ./wttr.in/go.sum ./
RUN go mod tidy && go mod download

# Copy source code
COPY ./wttr.in/. .

# Run the official build process
RUN bash build.sh build

# ========================
# Runtime stage (small image)
# ========================
FROM debian:bookworm-slim

WORKDIR /app

# Copy the built binary
COPY --from=builder /app/srv /app/bin/srv

# Minimal runtime dependencies
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates gettext && \
    useradd -u 1000 -m wttr && \
    mkdir -p /app/cache && \
    mkdir -p /app/log && \
    mkdir -p /app/data && \
    mkdir -p /app/etc && \
    chown -R wttr:wttr /app

# Environment variables
ENV WTTR_MYDIR="/app"
# ENV WTTR_GEOLITE="/app/GeoLite2-City.mmdb"
ENV WTTR_LISTEN_HOST="0.0.0.0"
ENV WTTR_LISTEN_PORT="8002"

# Use entrypoint script to substitute secrets in config
COPY docker-entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

USER wttr
ENTRYPOINT ["docker-entrypoint.sh"]