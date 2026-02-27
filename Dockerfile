# --- Stage 1: Build ---
FROM alpine:3.20 AS builder

# Install the musl-compatible build tools required for compilation (GCC, make, etc.).
RUN apk update && \
    apk add --no-cache \
    build-base \
    musl-dev \
    linux-headers \
    git

WORKDIR /usr/src
RUN git clone --branch version-3.51.2 --depth 1 https://github.com/sqlite/sqlite.git
RUN mkdir bld
WORKDIR /usr/src/bld
RUN ../sqlite/configure
RUN make sqlite3_rsync

# --- Stage 2: Final ---
FROM alpine:3.20

# Install minimal runtime dependencies (zlib is common for rsync)
RUN apk add --no-cache zlib libgcc

# Copy binary from builder
COPY --from=builder /usr/src/bld/sqlite3_rsync /usr/local/bin/sqlite3_rsync
RUN chmod +x /usr/local/bin/sqlite3_rsync

ENTRYPOINT ["sqlite3_rsync"]