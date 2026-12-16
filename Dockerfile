FROM golang:1.27.5-alpine3.24 AS builder

WORKDIR /app
COPY . /app
RUN CGO_ENABLED=0 go build .

FROM alpine:3.24.4

WORKDIR /app
COPY --from=builder /app/glance .

EXPOSE 8080/tcp
ENTRYPOINT ["/app/glance", "--config", "/app/config/glance.yml"]
COPY dashboard.yml /app/config/glance.yml
RUN mkdir -p /app/data/assets

ENTRYPOINT ["/bin/sh", "-c", "mkdir -p /app/data/assets && exec /app/glance --config /app/config/glance.yml"]
