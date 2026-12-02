# 04 — Supervision & Observabilité : Prometheus + Coroot (Membre 4)

## Responsabilités
- Déploiement de **Prometheus** + exporters (`node-exporter`, `cAdvisor`) en mode global sur Swarm
- Configuration des règles d'alerte (`alert_rules.yml`) et tests de déclenchement
- Déploiement de **Coroot** + agents eBPF (`coroot-node-agent`) sur les 4 nœuds
- Analyse de la cartographie des services (Service Map), latence et diagnostics

## Fichiers attendus
- `prometheus/prometheus.yml`
- `prometheus/alert_rules.yml`
- `coroot/coroot-stack.yml`
- `monitoring-stack.yml`
