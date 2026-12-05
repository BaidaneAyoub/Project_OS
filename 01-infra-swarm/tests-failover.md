# Vérifications et test de panne — Membre 1

Ces résultats ont été observés sur les quatre VMs du projet. La VM `worker01` a été arrêtée puis redémarrée à la fin du test.

## État du cluster

Commande exécutée sur `manager01` :

```bash
sudo docker node ls
```

Résultat observé : les quatre nœuds étaient `Ready`; `manager01` était `Leader`, `manager02` était `Reachable`, et les deux workers étaient `Ready`.

Le réseau `app-network` existait avec le driver `overlay` et le scope `swarm`.

## Synchronisation horaire

`chronyc tracking` a été vérifiée sur les quatre VMs. Les quatre utilisaient des sources NTP de strate 3; la différence `System time` observée était inférieure à 3 ms sur chaque VM.

## Test de tolérance à la panne d'un worker

Depuis `manager01`, création de deux réplicas Nginx, limités aux workers et reliés au réseau overlay :

```bash
sudo docker service create \
  --name m1-failover-test \
  --replicas 2 \
  --constraint 'node.role==worker' \
  --network app-network \
  nginx:alpine
sudo docker service ps m1-failover-test
```

Avant la panne, un réplica tournait sur chaque worker. `worker01` a ensuite été arrêté depuis Windows :

```powershell
vagrant halt worker01
vagrant ssh manager01 -c "sudo docker node ls"
vagrant ssh manager01 -c "sudo docker service ps m1-failover-test"
```

Pendant la panne, Swarm a marqué `worker01` `Down` et les deux réplicas désirés tournaient sur `worker02`. Une ancienne tâche de `worker01` est restée affichée brièvement pendant la convergence; après le retour de `worker01`, son état est devenu `Shutdown`, et le service est revenu à `2/2` réplicas actifs.

La VM a été redémarrée et le cluster vérifié :

```powershell
vagrant up worker01
vagrant ssh manager01 -c "sudo docker node ls"
vagrant ssh manager01 -c "sudo docker service rm m1-failover-test"
```

À la fin, les quatre nœuds étaient `Ready` et le service de test a été supprimé.

## Limite de cette vérification

Ce test vérifie la reprise d'un service après la panne d'un worker. La panne d'un manager n'a pas été testée. Avec seulement deux managers, une panne de l'un d'eux fait perdre le quorum nécessaire aux changements Swarm.
