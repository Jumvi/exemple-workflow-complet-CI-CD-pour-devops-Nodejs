# AdonisJS Full CI/CD Example (Educational Skeleton)

This repository is an educational skeleton demonstrating a full CI/CD pipeline:
- CI: compilation, unit & integration tests, lint, coverage, CodeQL (SAST), npm audit (SCA), gitleaks (secrets), OWASP ZAP baseline (DAST)
- CD: Terraform provisioning (DigitalOcean), Docker build & push, deploy via SSH + docker-compose
- Monitoring placeholders: Prometheus scrape config + README

Replace the `app/` folder with your real AdonisJS app and adapt the build/start commands.

Required GitHub Secrets for CD/Scans:
- DO_TOKEN
- SSH_PRIVATE_KEY
- SERVER_IP, SERVER_USER
- DOCKERHUB_USERNAME, DOCKERHUB_TOKEN
- SNYK_TOKEN (optional), SONAR_TOKEN (optional)

Quick local demo:
  docker build -t local/adonis-full:local .
  docker compose up -d
  curl http://localhost:3333/health
