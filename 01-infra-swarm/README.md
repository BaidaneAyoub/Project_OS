# 01 — Infra, Réseau & Cluster Docker Swarm (Membre 1)

## Environnement Isolé (VirtualBox + Vagrant)
Toutes les VMs, disques virtuels et boxes sont stockés uniquement dans `C:\BDIA-VMs\` pour garder Windows propre et permettre une suppression complète en fin de projet.

### 1. Lancer les 4 nœuds Ubuntu 22.04
```powershell
cd 01-infra-swarm
vagrant up
```
Cela crée automatiquement :
- `manager01` (`192.168.56.11`, 1 GB RAM, +10 GB disque GlusterFS)
- `manager02` (`192.168.56.12`, 1 GB RAM, +10 GB disque GlusterFS)
- `worker01`  (`192.168.56.13`, 1 GB RAM, +10 GB disque GlusterFS)
- `worker02`  (`192.168.56.14`, 1 GB RAM, +10 GB disque GlusterFS)

### 2. Initialiser le cluster Docker Swarm
```powershell
vagrant ssh manager01 -c "bash /vagrant/scripts/init-swarm.sh"
```
Copier la commande `docker swarm join` affichée pour `manager02` (Manager) et pour `worker01` / `worker02` (Workers) :
```powershell
vagrant ssh manager02 -c "<COMMANDE_JOIN_MANAGER>"
vagrant ssh worker01  -c "<COMMANDE_JOIN_WORKER>"
vagrant ssh worker02  -c "<COMMANDE_JOIN_WORKER>"
```

### 3. Vérification & Test de panne
```powershell
vagrant ssh manager01 -c "docker node ls"
vagrant ssh manager01 -c "chronyc tracking"
```
Test de tolérance aux pannes :
```powershell
vagrant ssh manager01 -c "docker service create --name test-nginx --replicas 2 -p 8088:80 nginx:alpine"
vagrant halt worker01
vagrant ssh manager01 -c "docker service ps test-nginx"
```

### 4. Suppression complète en fin de projet
```powershell
.\scripts\cleanup.ps1
```
