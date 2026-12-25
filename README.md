# sculta-docker

Docker-Verpackung für `sculta-server`, den HTTP-Server von Sculta, einer 3D-Modellierungs-Engine für KI-Agenten.

- Herkunft und Quellcode: https://github.com/wrong-nebula/sculta
- Lizenz von Sculta: [GPL-3.0-or-later](https://github.com/wrong-nebula/sculta/blob/main/LICENSE)
- Kein offizielles Sculta-Projekt.
- Die Dateien in diesem Repo stehen unter MIT (siehe `LICENSE`).

## Start

    docker compose up -d
    curl http://127.0.0.1:8080/health

Einstellungen stehen in `.env`. Die API hat keine Anmeldung.

Das Image wird täglich mit Scultas eigenem Dockerfile aus dem neuesten Release gebaut.
Update: `docker compose pull && docker compose up -d`
