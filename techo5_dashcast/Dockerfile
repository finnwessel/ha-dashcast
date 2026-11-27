# Wraps the upstream dashcast image (TECHO5, MIT) as a Home Assistant app:
# the app's options become dashcast's environment variables.
FROM ghcr.io/huskerminion/techo5-dashcast:latest

USER root
RUN apt-get update \
 && apt-get install -y --no-install-recommends jq \
 && rm -rf /var/lib/apt/lists/*
COPY run.sh /run.sh
RUN chmod 0755 /run.sh
# Starts as root only to read /data/options.json (root-only); run.sh then drops to nobody
# (65534) before starting dashcast, as upstream runs it: Chrome's sandbox is off, the container is the wall.
ENTRYPOINT ["/run.sh"]
