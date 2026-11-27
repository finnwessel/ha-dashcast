# Wraps the upstream dashcast image (TECHO5, MIT) as a Home Assistant app:
# the app's options become dashcast's environment variables.
FROM ghcr.io/huskerminion/techo5-dashcast:latest

USER root
RUN apt-get update \
 && apt-get install -y --no-install-recommends jq \
 && rm -rf /var/lib/apt/lists/*
COPY run.sh /run.sh
RUN chmod 0755 /run.sh
# Back to nobody, as upstream runs it: Chrome's sandbox is off, the container is the wall.
USER 65534:65534
ENTRYPOINT ["/run.sh"]
