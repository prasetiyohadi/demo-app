# --- Stage 1: Build ---
FROM golang:1.25.5-alpine3.23 AS builder
WORKDIR /app

# Install dependencies first (better caching)
COPY go.mod go.sum ./
RUN go mod download

COPY . .
# Compile as a static binary for "scratch" compatibility
RUN CGO_ENABLED=0 GOOS=linux go build -o demo-app .

# --- Stage 2: Final Image ---
FROM scratch 
WORKDIR /
# Copy only the compiled binary from the builder
COPY --from=builder /app/demo-app /demo-app

# Expose the port
EXPOSE 8080

# Run the app
ENTRYPOINT ["/demo-app"]
