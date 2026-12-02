# 02 — Stockage Distribué GlusterFS & Sauvegarde (Membre 2)

## Responsabilités
- Préparation des disques/partitions et installation de `glusterfs-server` / `glusterfs-client`
- Création du volume répliqué (`gv0`) et montage persistant (`/mnt/glusterfs`) sur les Workers
- Scripts et procédures de sauvegarde (`backup.sh`) et de restauration (`restore.sh`)
- Tests de réplication, perte de nœud de stockage et restauration

## Fichiers attendus
- `scripts/setup-gluster.sh`
- `scripts/mount-volume.sh`
- `backup-restore/backup.sh`
- `backup-restore/restore.sh`
- `backup-restore/procedure.md`
