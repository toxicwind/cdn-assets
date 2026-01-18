# syntax=docker/dockerfile:1.7
FROM darthsim/imgproxy:latest

# Metadata
LABEL maintainer="effusion-labs"
LABEL description="Cutting-edge image CDN via Imgproxy"

# Environment defaults (can be overridden by compose)
ENV IMGPROXY_LOCAL_FILESYSTEM_ROOT=/data
ENV IMGPROXY_BIND=0.0.0.0:8080

EXPOSE 8080
# Imgproxy has built-in health check endpoint
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s CMD wget -qO- http://localhost:8080/health || exit 1
