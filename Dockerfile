# Build stage
FROM golang:1.24.1-alpine AS builder

WORKDIR /app

COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN go build -o ./bin/api ./cmd/api

# Run stage
FROM alpine:latest

WORKDIR /app

COPY --from=builder /app/bin/api .

EXPOSE 4000

CMD ["./api"]
