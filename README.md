# sculta-docker

Docker packaging for `sculta-server`, the HTTP server of Sculta, a 3D modeling engine for AI agents.

- Upstream project and source code: https://github.com/wrong-nebula/sculta
- Sculta license: [GPL-3.0-or-later](https://github.com/wrong-nebula/sculta/blob/main/LICENSE)
- This is not an official Sculta project.
- The files in this repository are licensed under MIT (see `LICENSE`).

## Usage

    docker compose up -d
    curl http://127.0.0.1:8080/health

Settings are in `.env`. The API has no authentication.

The image is built daily from the latest Sculta release using Sculta's own Dockerfile (one compiler flag removed so that it builds).
Update: `docker compose pull && docker compose up -d`
