FROM alpine:3.21
RUN apk add --no-cache curl jq bash
COPY entrypoint.sh /usr/local/bin/slaterule-audit
RUN chmod +x /usr/local/bin/slaterule-audit
ENTRYPOINT ["/usr/local/bin/slaterule-audit"]
