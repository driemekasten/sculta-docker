FROM alpine:3 AS download
ARG SCULTA_VERSION
WORKDIR /dl
RUN test -n "$SCULTA_VERSION" \
 && base=https://github.com/wrong-nebula/sculta/releases/download/$SCULTA_VERSION \
 && wget -q $base/sculta-server-linux-x86_64-musl.tar.gz $base/sculta-linux-x86_64-musl.sha256 \
 && grep ' sculta-server-linux-x86_64-musl.tar.gz$' sculta-linux-x86_64-musl.sha256 | sha256sum -c - \
 && tar -xzf sculta-server-linux-x86_64-musl.tar.gz \
 && wget -q https://raw.githubusercontent.com/wrong-nebula/sculta/$SCULTA_VERSION/LICENSE

FROM scratch
COPY --from=download /dl/sculta-server /sculta-server
COPY --from=download /dl/LICENSE /LICENSE
ENV SCULTA_BIND=0.0.0.0:8080
EXPOSE 8080
USER 65534:65534
ENTRYPOINT ["/sculta-server"]
