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

The image is built daily from the static binary of the latest Sculta release.
Update: `docker compose pull && docker compose up -d`

## MCP server

The `sculta-mcp` service is reachable at `http://<host>:8081/mcp` (streamable HTTP).
Set `SCULTA_MCP_HOST` in `.env` to the host name or IP that clients use. Exported files are written to `./data`.
