FROM openfga/openfga:latest AS source
FROM alpine:latest

RUN apk add --no-cache ca-certificates
COPY --from=source /openfga /usr/local/bin/openfga

ENV OPENFGA_HTTP_ADDR=0.0.0.0:10000
ENV OPENFGA_PLAYGROUND_ENABLED=false

EXPOSE 10000

CMD ["/bin/sh", "-c", "openfga migrate && openfga run"]
