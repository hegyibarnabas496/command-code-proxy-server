FROM golang:1.26-alpine AS build

WORKDIR /src
COPY go.mod go.sum ./
RUN go mod download
COPY . .
RUN CGO_ENABLED=0 GOOS=linux go build -trimpath -ldflags="-s -w" -o /out/command-code-proxy .

FROM alpine:3.22

RUN apk add --no-cache ca-certificates wget

COPY --from=build /out/command-code-proxy /app/command-code-proxy

EXPOSE 55990

HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:55990/health >/dev/null || exit 1

ENTRYPOINT ["/app/command-code-proxy"]
CMD ["-host", "0.0.0.0"]
