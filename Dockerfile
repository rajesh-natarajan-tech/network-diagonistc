FROM alpine:latest

# Install networking diagnostic tools
RUN apk add --no-cache \
    curl openssl bash tcptraceroute tcpdump 

# Set default working directory
WORKDIR /workspace

# Keep container running for interactive diagnostics
CMD ["/bin/bash"]
