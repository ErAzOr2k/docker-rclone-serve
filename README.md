# Docker rclone serve

Serves an rclone remote over HTTP, WebDAV, FTP and other protocols.

## Docker image

    ghcr.io/erazor2k/docker-rclone-serve:latest

Dated tags are published as well and can be used for rollbacks.
AMD64 only. The image was previously published on Docker Hub as
`erazor/rclone-serve`.

## Installation

See `compose.yaml` for an example.

    docker compose up -d

## Environment variables

| Variable | Description | Default |
|---|---|---|
| REMOTE | Remote to serve, e.g. `myremote:path` | Required |
| PROTOCOL | Protocol for `rclone serve` | http |
| OPTIONS | Additional rclone options | `--addr :8080` |

The rclone configuration is read from `/config/rclone.conf`.

There is no authentication by default. Add `--user` and `--pass`
to `OPTIONS` if others can reach the port.

## Updates

GitHub Actions rebuilds and tests the image regularly.

    docker compose pull
    docker compose up -d
