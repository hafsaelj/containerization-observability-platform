# Monitoring - Worker 2 (Tasnim)

## Environnement
- Ubuntu WSL2 avec systemd
- Docker Engine natif
- Tailscale : 100.114.242.8

## Services operationnels
- Prometheus v3.5.0
- Node Exporter
- cAdvisor
- Coroot Node Agent

## Prometheus
- Configuration active : docker-compose.yml
- Retention : 7 jours / 2 GB
- Volume persistant : monitoring_prometheus-data
- 6 targets UP lors du dernier audit
- Monitoring de Worker 2, Manager 1 et Manager 2

## Configurations preparees, non deployees
- compose.yml : stack de monitoring complete
- coroot/compose.yml : Coroot et ClickHouse
- grafana/ : dashboard et provisioning
- prometheus/rules/alerts.yml : alertes non activees

Ne pas deployer compose.yml en parallele de
docker-compose.yml sans adaptation prealable.

## Stockage GlusterFS
- Fichier disque : /srv/gluster/brick1.img
- Capacite : 5 Gio
- Systeme de fichiers : XFS
- Montage : /bricks/bdia
- Brick : /bricks/bdia/brick
- Montage persistant configure dans /etc/fstab
- Dependances systemd configurees pour Glusterd
- Glusterd actif
- Test apres redemarrage restant a effectuer
- Volume distribue restant a creer collectivement

## Securite
- Le fichier .env est exclu de Git.
- .env.example contient le modele des variables.
- Aucun secret reel ne doit etre publie.

## Etat au 15/12/2026
- Taches C31 a C38 realisees.
- Docker : 6 conteneurs actifs lors de l'audit.
- Prometheus : 6/6 targets UP.
- Stockage XFS monte en lecture/ecriture.
- Tailscale, SSH et Swarm actifs.
