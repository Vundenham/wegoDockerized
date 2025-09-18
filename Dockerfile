FROM golang:latest AS builder

# Needed ENV CGO_ENABLED=0 to statically link binary to be independant for alpine
ENV CGO_ENABLED=0
RUN go install github.com/schachmat/wego@latest

FROM alpine:latest
WORKDIR /app
COPY --from=builder /go/bin/wego .
COPY runWego.sh /app/

ENV OWM_API_KEY=your_openweathermap_key
ENV LOCATION=your_location

# Used to generate the ~/.wegorc
RUN ./wego || true
RUN sed -i "s/^owm-api-key=.*/owm-api-key=$OWM_API_KEY/" ~/.wegorc
RUN sed -i "s/^location=.*/location=$LOCATION/" ~/.wegorc
RUN chmod +x /app/runWego.sh

CMD ["/app/runWego.sh"]