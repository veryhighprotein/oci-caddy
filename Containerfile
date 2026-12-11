FROM docker.io/caddy:builder AS builder

ENV GOPROXY=direct

RUN xcaddy build \
--with github.com/caddy-dns/ovh \
--with github.com/mholt/caddy-l4 \
--with github.com/dulli/caddy-wol \
--with github.com/veryhighprotein/caddy-wol-ssh

FROM docker.io/caddy:latest

COPY --from=builder /usr/bin/caddy /usr/bin/caddy
