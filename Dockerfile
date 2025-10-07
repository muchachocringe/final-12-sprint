FROM golang:1.23-alpine AS builder

WORKDIR /app

COPY go.mod ./
COPY go.sum ./

RUN go mod download

COPY *.go ./

RUN go build -o tracker .

FROM alpine:latest

WORKDIR /root/

COPY --from=builder /app/tracker .

CMD ["./tracker"]