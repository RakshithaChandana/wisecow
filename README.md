# 🐮 Wisecow: Containerisation and Deployment

Containerising a Bash web server and building its delivery pipeline, step by step.
Each request returns a random quote spoken by a cow.

## Tech Stack
`Bash` `Linux` `Docker` `Git` `GitHub`

## How It Works
```
Browser ──request──▶ netcat (:4499) ──▶ handleRequest
   ▲                     ▲                    │
   └──────response───────┴────── FIFO ◀───────┘
```
The script builds each reply with `fortune` and `cowsay`, and sends it back
to netcat through a named pipe.

## Quick Start
```bash
docker build -t wisecow:v1 .
docker run -d --name wisecow -p 4499:4499 wisecow:v1
curl http://localhost:4499
```

## Troubleshooting Log
**Build failed with exit code 127**
`sudo` does not exist in the base image. Removed it, as the build runs as root.

**Container exited with `Install prerequisites.`**
The packages were installed, but `/usr/games` was not in `PATH`.
Located the binaries with `dpkg -L` and fixed it with `ENV PATH`.

## Roadmap
- [x] Run and understand the application
- [x] Containerise it with Docker
- [ ] Build and push the image with GitHub Actions
- [ ] Deploy to Kubernetes
- [ ] Secure it with TLS
- [ ] Automate deployment

## Credits
Application by [nyrahul/wisecow](https://github.com/nyrahul/wisecow) (Apache-2.0).
Containerisation and deployment work by me.
