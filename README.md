# 🐮 Wisecow on Kubernetes

![ci-cd](https://github.com/RakshithaChandana/wisecow/actions/workflows/ci-cd.yaml/badge.svg)

A Bash web server that replies with a cow quote, containerised and deployed
to Kubernetes with TLS and a GitHub Actions pipeline.

## Tech Stack
`Bash` `Docker` `Kubernetes (kind)` `Traefik` `Helm` `GitHub Actions` `GHCR`

## Pipeline
Push to `main` → build → test container → push to GHCR → create a temporary
kind cluster → deploy with TLS → test over HTTPS

![Pipeline](docs/pipeline.png)

## Run with Docker
```bash
docker build -t wisecow:v1 .
docker run -d -p 4499:4499 wisecow:v1
curl http://localhost:4499
```

## Deploy on Kubernetes
```bash
kind create cluster --name wisecow
helm repo add traefik https://traefik.github.io/charts
helm repo update
helm install traefik traefik/traefik -n traefik --create-namespace

openssl req -x509 -nodes -newkey rsa:2048 -days 365 \
  -keyout tls.key -out tls.crt -subj "/CN=wisecow.local" \
  -addext "subjectAltName=DNS:wisecow.local"
kubectl create secret tls wisecow-tls --cert=tls.crt --key=tls.key

kubectl apply -f k8s/
kubectl -n traefik port-forward svc/traefik 8443:443
```
In another terminal:
```bash
curl --cacert tls.crt --resolve wisecow.local:8443:127.0.0.1 https://wisecow.local:8443/
```

![HTTPS](docs/https.png)

## Scripts
```bash
./scripts/system_health.sh                   # alerts above 80% CPU, memory, disk
./scripts/backup.sh <folder> user@host:/path # compress and copy with rsync
```

## Problems I Solved
| Problem | Cause and fix |
|---|---|
| Build exit code 127 | No `sudo` in the image; removed it |
| `Install prerequisites.` | Added `/usr/games` to `PATH` |
| Invalid workflow file | Fixed YAML indentation and runner name |
| Traefik default certificate | Ingress was not applied |
| Empty image name in deploy | Added job `outputs` and step `id` |

## Limitations
- Self-signed certificate, for local use
- The pipeline's cluster is temporary
- The app handles one request at a time
- The container runs as root (to be improved)

## Credits
Application by [nyrahul/wisecow](https://github.com/nyrahul/wisecow) (Apache-2.0).