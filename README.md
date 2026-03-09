# Clash of Clans Private Server — Docker Setup

A fully containerised Clash of Clans private server running on a VPS **without interfering with an existing WoW AzerothCore installation**.

---

## Emulator selection

After comparing available open-source CoC emulators on GitHub the following candidates were evaluated:

| Project | Language | Stars | Last push | DB required |
|---------|----------|-------|-----------|-------------|
| [Greedycell/25Clash](https://github.com/Greedycell/25Clash) | Node.js | 2 | 2026-03-08 | None |
| [Apexpowa/ACS](https://github.com/Apexpowa/ACS) | Node.js | 2 | 2026-03-07 | MongoDB |

**Selected: `Greedycell/25Clash`**  
Reasons: most recently updated, zero external database dependency (simpler Docker setup), GPL-3.0 open-source license, targets CoC client 18.0.5 (2025).

---

## Port isolation

| Service | Port | Protocol |
|---------|------|----------|
| CoC server (this project) | **9339** | TCP |
| WoW Auth (AzerothCore) | 3724 | TCP |
| WoW World (AzerothCore) | 8085 | TCP |
| WoW SOAP | 8086 | TCP |
| WoW MySQL | 3306 | TCP |

Port 9339 is the CoC standard and does **not** overlap with AzerothCore ports.

---

## Prerequisites

- Docker ≥ 20.10
- Docker Compose v2 (`docker compose`)
- Internet access on the VPS (to pull the Node.js image and clone 25Clash)

---

## Quick start

```bash
# 1. Create the deployment directory
sudo mkdir -p /opt/coc-server
sudo chown "$USER":"$USER" /opt/coc-server

# 2. Copy project files into the deployment directory
#    (or clone this repository directly)
cp Dockerfile docker-compose.yml config.json /opt/coc-server/
cd /opt/coc-server

# 3. Build the Docker image
#    This clones 25Clash and installs its Node.js dependencies inside the image.
docker compose build

# 4. Start the server in detached mode
docker compose up -d

# 5. Verify the server is running
docker compose ps
docker compose logs -f coc-server
```

Expected log output when the server starts successfully:

```
   ___  _____  ___  __    ____  ___  __  __
  |__ \| ____| / __|| |  / __ \/ __||  \/  |
    / /| |__  | |   | | / / | |\__ \| |  | |
   |_| |____| |_|   |_|/_/|_|_||___/|_|  |_|

[SERVER] >> Server started on 9339 port!
```

---

## Configuration (`config.json`)

| Key | Default | Description |
|-----|---------|-------------|
| `Server.Port` | `9339` | TCP port the server listens on |
| `Server.Debug` | `false` | Verbose packet logging |
| `Server.StreamerMode` | `true` | Hides client IPs in logs |

To change the host-side port (e.g. if 9339 is taken) edit the `ports` mapping in `docker-compose.yml`:

```yaml
ports:
  - "9340:9339"   # expose on host port 9340, keep internal port 9339
```

---

## Managing the server

```bash
# Stop the server
docker compose down

# Restart after a config change
docker compose restart coc-server

# View live logs
docker compose logs -f coc-server

# Rebuild the image (e.g. after upstream 25Clash updates)
docker compose up -d --build
```

---

## Connecting a client

Use the **25Clash client** linked in the [25Clash README](https://github.com/Greedycell/25Clash#readme) and point it to your VPS IP on port **9339**.

---

## Disclaimer

This project is for **educational and testing purposes only**.  
Neither this repository nor 25Clash is affiliated with or endorsed by Supercell Oy.  
"Clash of Clans" is a trademark of Supercell Oy.