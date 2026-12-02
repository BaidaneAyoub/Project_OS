# 01 — Infra, Réseau & Cluster Docker Swarm (Membre 1)

## Responsabilités
- Préparation des 4 VMs Ubuntu Server (`manager01`, `manager02`, `worker01`, `worker02`)
- Configuration réseau, `/etc/hosts`, synchronisation horaire (`chrony`), firewall
- Installation de Docker Engine et initialisation du cluster Docker Swarm (2 Managers + 2 Workers)
- Configuration des réseaux `overlay` et tests de tolérance aux pannes

## Fichiers attendus
- `scripts/setup-node.sh`
- `scripts/init-swarm.sh`
- `hosts` (modèle `/etc/hosts`)
- `tests-failover.md`
