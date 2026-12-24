FROM rclone/rclone:latest

LABEL org.opencontainers.image.title="rclone serve"
LABEL org.opencontainers.image.source="https://github.com/ErAzOr2k/docker-rclone-serve"

ENV PROTOCOL="http"
ENV REMOTE=
ENV OPTIONS="--addr :8080"

VOLUME ["/config"]

EXPOSE 8080

COPY start.sh /
RUN chmod +x /start.sh

ENTRYPOINT []
CMD ["/start.sh"]
