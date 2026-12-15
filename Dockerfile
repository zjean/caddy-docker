ARG CADDY_VERSION=2.11.9
ARG CADDY_DOCKER_PROXY_VERSION=v2.13.1

FROM caddy:${CADDY_VERSION}-builder AS builder
ARG CADDY_DOCKER_PROXY_VERSION

RUN xcaddy build \
  --with github.com/lucaslorentz/caddy-docker-proxy/v2@${CADDY_DOCKER_PROXY_VERSION} \
  --with github.com/caddy-dns/mijnhost \
  --with github.com/mholt/caddy-dynamicdns@67d107a42c02 \
  --with github.com/caddy-dns/duckdns \
  --with github.com/caddyserver/replace-response


FROM caddy:${CADDY_VERSION}

COPY --from=builder /usr/bin/caddy /usr/bin/caddy

CMD ["caddy", "docker-proxy"]
