FROM alpine:3 AS download
ARG SCULTA_VERSION
WORKDIR /dl
RUN test -n "$SCULTA_VERSION" \
 && base=https://github.com/wrong-nebula/sculta/releases/download/$SCULTA_VERSION \
 && wget -q $base/sculta-server-linux-x86_64-musl.tar.gz $base/sculta-linux-x86_64-musl.tar.gz $base/sculta-linux-x86_64-musl.sha256 \
 && grep ' sculta-server-linux-x86_64-musl.tar.gz$' sculta-linux-x86_64-musl.sha256 | sha256sum -c - \
 && grep ' sculta-linux-x86_64-musl.tar.gz$' sculta-linux-x86_64-musl.sha256 | sha256sum -c - \
 && tar -xzf sculta-server-linux-x86_64-musl.tar.gz \
 && tar -xzf sculta-linux-x86_64-musl.tar.gz \
 && wget -q https://raw.githubusercontent.com/wrong-nebula/sculta/$SCULTA_VERSION/LICENSE

# MCP server: stdio binary behind an HTTP bridge (build with --target mcp)
FROM ghcr.io/sparfenyuk/mcp-proxy:latest AS mcp
COPY --from=download /dl/sculta-mcp /usr/local/bin/sculta-mcp
COPY --from=download /dl/LICENSE /usr/share/licenses/sculta/LICENSE
WORKDIR /data
EXPOSE 8081
# mcp-proxy refuses an empty token, so drop it when unset
ENTRYPOINT ["/bin/sh", "-c", "[ -n \"$MCP_PROXY_AUTH_TOKEN\" ] || unset MCP_PROXY_AUTH_TOKEN; exec mcp-proxy \"$@\"", "--"]

# HTTP server (default target)
FROM scratch
COPY --from=download /dl/sculta-server /sculta-server
COPY --from=download /dl/LICENSE /LICENSE
ENV SCULTA_BIND=0.0.0.0:8080
EXPOSE 8080
USER 65534:65534
ENTRYPOINT ["/sculta-server"]
