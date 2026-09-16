# syntax=docker/dockerfile:1

ARG ALPINE_VERSION=3.24

FROM alpine:${ALPINE_VERSION}

LABEL org.opencontainers.image.title="autoheal" \
      org.opencontainers.image.description="Monitor and restart unhealthy Docker containers" \
      org.opencontainers.image.source="https://github.com/AsierZunzu/docker-autoheal" \
      org.opencontainers.image.licenses="MIT"

RUN apk add --no-cache curl jq

ENV AUTOHEAL_CONTAINER_LABEL=autoheal \
    AUTOHEAL_START_PERIOD=0 \
    AUTOHEAL_INTERVAL=5 \
    AUTOHEAL_DEFAULT_STOP_TIMEOUT=10 \
    DOCKER_SOCK=/var/run/docker.sock \
    CURL_TIMEOUT=30 \
    WEBHOOK_URL="" \
    WEBHOOK_JSON_KEY="content" \
    APPRISE_URL="" \
    POST_RESTART_SCRIPT=""

COPY docker-entrypoint /

HEALTHCHECK --interval=5s CMD ["/docker-entrypoint", "healthcheck"]

ENTRYPOINT ["/docker-entrypoint"]

CMD ["autoheal"]
