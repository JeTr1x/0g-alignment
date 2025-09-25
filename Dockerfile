FROM debian:stable-slim

RUN apt-get update && apt-get install -y \
    wget \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
RUN wget https://github.com/0gfoundation/alignment-node-release/releases/download/v1.0.0/alignment-node.tar.gz \
    && tar -xzf alignment-node.tar.gz \
    && rm alignment-node.tar.gz \
    && mv alignment-node/0g-alignment-node 0g-alignment-node \
    && chmod +x 0g-alignment-node


ENTRYPOINT ["./0g-alignment-node"]
CMD ["start", "--mainnet"]
