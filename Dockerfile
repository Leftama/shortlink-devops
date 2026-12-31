# Etapa 1: Compilación
FROM golang:1.26-alpine AS builder
WORKDIR /app
COPY go.mod go.sum ./
RUN go mod download
COPY main.go ./
RUN CGO_ENABLED=0 GOOS=linux go build -ldflags="-s -w" -o shortlink .

# Etapa 2: Imagen final minimalista
FROM alpine:3.20
RUN adduser -D -g '' appuser
WORKDIR /app
COPY --from=builder /app/shortlink .
USER appuser
EXPOSE 8080
CMD ["./shortlink"]
