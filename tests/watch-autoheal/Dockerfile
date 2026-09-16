FROM alpine:3.24

RUN apk add --no-cache bash docker


WORKDIR /app
COPY . .

ENTRYPOINT ["/app/entrypoint.sh"]