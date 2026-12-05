# Architecture réseau — Membre 1

## Topologie déployée

```mermaid
flowchart TB
    Host["PC Windows\nVagrant + VirtualBox"]
    Internet[("Internet")]
    Host -->|"NAT : téléchargements et SSH transféré"| Internet
    Host -->|"Réseau privé VirtualBox\n192.168.56.0/24"| Swarm

    subgraph Swarm["Docker Swarm — Ubuntu Server 22.04"]
        M1["manager01\n192.168.56.11\nLeader"]
        M2["manager02\n192.168.56.12\nManager"]
        W1["worker01\n192.168.56.13\nWorker"]
        W2["worker02\n192.168.56.14\nWorker"]
        Overlay[("overlay app-network")]
        M1 --- M2
        M1 --- W1
        M1 --- W2
        M1 --- Overlay
        M2 --- Overlay
        W1 --- Overlay
        W2 --- Overlay
    end

    D1[("Disque virtuel 10 GB\nréservé à GlusterFS — Membre 2")]
    D2[("Disque virtuel 10 GB\nréservé à GlusterFS — Membre 2")]
    D3[("Disque virtuel 10 GB\nréservé à GlusterFS — Membre 2")]
    D4[("Disque virtuel 10 GB\nréservé à GlusterFS — Membre 2")]
    M1 --- D1
    M2 --- D2
    W1 --- D3
    W2 --- D4
```

Chaque VM utilise actuellement 1 GB de RAM et 2 vCPU, pour pouvoir lancer les quatre VMs sur le PC de développement. Le guide recommande 2 GB par VM; la valeur peut être augmentée dans `Vagrantfile` si le PC dispose de suffisamment de mémoire.

Le réseau privé sert à la communication entre les nœuds. Les ports Swarm ouverts sont `2377/tcp` (gestion), `7946/tcp` et `7946/udp` (découverte des nœuds), et `4789/udp` (trafic overlay). Le NAT sert à l'accès Internet et au SSH depuis Windows.

Les disques de 10 GB sont attachés aux VMs, mais ils ne sont pas encore partitionnés ni montés en GlusterFS; cette configuration appartient au Membre 2. Harbor, l'application Web, Prometheus et Coroot sont aussi des étapes séparées.

## Répartition des rôles

- `manager01` est le leader Swarm; `manager02` est un manager supplémentaire.
- `worker01` et `worker02` exécutent les services applicatifs.
- Le réseau overlay `app-network` permet aux services Swarm de communiquer entre nœuds.

Avec deux managers, le cluster a besoin des deux pour conserver le quorum Raft. Une panne d'un manager peut donc bloquer les changements de configuration; pour tolérer cette panne, il faudrait un troisième manager.
