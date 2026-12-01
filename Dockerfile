FROM rust:1-bookworm AS build
WORKDIR /src
COPY Cargo.toml Cargo.lock ./
COPY src ./src
RUN cargo build --release --locked

FROM debian:bookworm-slim
RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates \
 && rm -rf /var/lib/apt/lists/*
COPY --from=build /src/target/release/trackinsight-proxy /usr/local/bin/trackinsight-proxy
ENV LISTEN_HOST=0.0.0.0 LISTEN_PORT=8191 RUST_LOG=info
EXPOSE 8191
USER nobody
CMD ["trackinsight-proxy"]
