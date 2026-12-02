# Plateforme de Conteneurisation et d'Observabilité (BDIA 2026)

> **École Nationale des Sciences Appliquées de Tétouan (ENSA Tétouan)**  
> **Stack :** Docker Swarm • Harbor • GlusterFS • Prometheus • Coroot

---

## 1. Présentation et Objectif du Projet

Ce projet consiste à concevoir, déployer et valider une **plateforme centralisée de conteneurisation, d'orchestration, de stockage distribué et d'observabilité**, illustrée par un **cas pratique concret** : la conteneurisation et le déploiement d'une application web complète.

### Objectifs principaux
- **Centraliser et automatiser** le déploiement des applications conteneurisées sur un cluster **Docker Swarm** (2 nœuds Manager + 2 nœuds Worker).
- **Sécuriser et centraliser les images Docker** via un registre privé **Harbor** (authentification, contrôle d'accès, scan de vulnérabilités, rétention et chiffrement TLS).
- **Assurer la persistance et la réplication des données** applicatives grâce au stockage distribué **GlusterFS**.
- **Superviser les ressources et services** (CPU, RAM, disque, réseau, conteneurs, alertes) avec **Prometheus** et ses exporters.
- **Diagnostiquer les performances et dépendances** applicatives (latence, erreurs, cartographie des services) avec **Coroot**.
- **Valider la résilience** de la plateforme via des tests de tolérance aux pannes et des procédures de sauvegarde/restauration.

---

## 2. Architecture Technique Cible

```text
                        ┌─────────────────────────────┐
                        │     Harbor (VM dédiée)      │
                        │  Registre Privé + TLS/Trivy │
                        └──────────────┬──────────────┘
                                       │ docker pull (HTTPS)
        ┌──────────────────────────────┴──────────────────────────────┐
        ▼                                                             ▼
┌───────────────────────────────────────────────────────────────────────────┐
│                         Cluster Docker Swarm                              │
│  ┌────────────────┐  ┌────────────────┐  ┌──────────────┐  ┌────────────┐ │
│  │   Manager 01   │  │   Manager 02   │  │  Worker 01   │  │ Worker 02  │ │
│  │ (Orchestration)│  │ (Orchestration)│  │ (App / Stack)│  │(App / Stack│ │
│  └────────────────┘  └────────────────┘  └──────┬───────┘  └─────┬──────┘ │
└─────────────────────────────────────────────────┼────────────────┼────────┘
                                                  │                │
                        ┌─────────────────────────┴────────────────┴────────┐
                        │        GlusterFS (Stockage Distribué Répliqué)    │
                        └───────────────────────────────────────────────────┘
                                                  ▲
        ┌─────────────────────────────────────────┴─────────────────────────┐
        │          Supervision & Observabilité (Prometheus + Coroot)        │
        └───────────────────────────────────────────────────────────────────┘
```

### Plan Réseau & Nœuds (Exemple)

| Hostname | Rôle | RAM | Disque | IP (Exemple) |
| :--- | :--- | :---: | :---: | :--- |
| `manager01` | Swarm Manager (Leader) + GlusterFS | 2 GB | 20 GB + 10 GB | `192.168.56.11` |
| `manager02` | Swarm Manager + GlusterFS | 2 GB | 20 GB + 10 GB | `192.168.56.12` |
| `worker01` | Swarm Worker + GlusterFS | 2 GB | 20 GB + 10 GB | `192.168.56.13` |
| `worker02` | Swarm Worker + GlusterFS | 2 GB | 20 GB + 10 GB | `192.168.56.14` |
| `harbor` | Registre Privé Harbor (TLS) | 4 GB | 30 GB | `192.168.56.15` |

---

## 3. Structure du Dépôt & Répartition d'Équipe (4 Membres)

```text
.
├── 01-infra-swarm/         # Membre 1 : VMs Ubuntu, réseau, NTP, Docker Swarm, tests de panne
├── 02-glusterfs-backup/    # Membre 2 : GlusterFS, volumes répliqués, scripts backup/restore
├── 03-harbor-app/          # Membre 3 : Harbor (TLS, Trivy) + Application Web + Dockerfile/Stack
├── 04-monitoring-coroot/   # Membre 4 : Prometheus, exporters, alertes, Coroot & agents eBPF
├── docs/                   # Schémas d'architecture, captures de tests, rapport final
├── .env.example            # Modèle des variables d'environnement (sans secrets)
├── .gitignore              # Exclusions (secrets, VMs, clés privées)
├── guide-projet-bdia-2026.html  # Guide interactif de l'équipe (Darija)
└── projet BDIA 2026.pdf    # Cahier des charges officiel
```

---

## 4. Workflow Git & Démarrage Rapide

1. **Cloner le dépôt et préparer les variables locales :**
   ```bash
   git clone <URL_DU_REPO>
   cd <NOM_DU_REPO>
   cp .env.example .env
   ```
   *(Ne jamais commiter le fichier `.env` ni les clés privées `*.key` / `*.pem`.)*

2. **Travailler sur sa branche dédiée :**
   - Membre 1 : `git checkout feature/infra-swarm`
   - Membre 2 : `git checkout feature/glusterfs-backup`
   - Membre 3 : `git checkout feature/harbor-app`
   - Membre 4 : `git checkout feature/prometheus-coroot`

3. **Tester sa partie avant de merger sur `main` :**
   - Pousser la branche (`git push origin feature/...`) et ouvrir une **Pull Request** vers `main`.
   - Récupérer les mises à jour de l'équipe : `git pull origin main`.

---

## 5. Critères de Recette (Validation Finale)

- [ ] Les 4 nœuds (2 Managers + 2 Workers) sont intégrés au cluster Swarm (`docker node ls`).
- [ ] L'application web pilote est déployée et mise à jour via Docker Swarm.
- [ ] Les nœuds autorisés téléchargent les images depuis Harbor via TLS/HTTPS.
- [ ] Les volumes GlusterFS sont montés sur les Workers et la réplication / tolérance aux pannes est validée.
- [ ] Prometheus collecte les métriques (nœuds + conteneurs) et déclenche les alertes de test.
- [ ] Coroot affiche la cartographie des services, la latence et les diagnostics de l'application.
- [ ] Les procédures de sauvegarde et de restauration sont testées et documentées.
