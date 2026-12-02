# 03 — Registre Privé Harbor & Application Web (Membre 3)

## Responsabilités
- Déploiement de Harbor sur VM dédiée avec chiffrement **TLS/HTTPS**
- Distribution du certificat CA (`ca.crt`) sur les 4 nœuds Docker Swarm
- Configuration des projets, comptes/RBAC, scanner Trivy et politiques de rétention
- Développement/conteneurisation de l'application web (`Dockerfile`, `docker-compose.yml`, `docker-stack.yml`)

## Fichiers attendus
- `harbor/harbor.yml.example`
- `harbor/generate-tls.sh`
- `web-app/` (code source, `Dockerfile`, `docker-compose.yml`, `docker-stack.yml`)
