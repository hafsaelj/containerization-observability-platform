# Worker 2 - Optimisation de Node Exporter

Responsable : Tasnim
Date : 16/12/2026
Version Node Exporter : 1.13.1

## Problemes identifies

- Deux montages tmpfs sur /run/user sous WSL2.
- Huit metriques filesystem dupliquees.
- Chemin udev incorrect dans le conteneur.
- Avertissements repetitifs dans Coroot.

## Corrections

- Exclusion ciblee du montage /run/user.
- Conservation des exclusions filesystem initiales.
- Configuration de --path.udev.data=/host/run/udev/data.
- Image Docker fixee par digest.
- Conservation du port localhost 9100.
- Politique de redemarrage unless-stopped.

## Validation

- Conteneur temporaire teste sur le port 19100.
- Cinq collectes HTTP 200 consecutives.
- Aucune erreur detectee apres les deux corrections.
- Prometheus : up = 1.
- Sept conteneurs de monitoring actifs.
- Stockage Ubuntu, Docker et GlusterFS surveille.

## Collecteurs principaux valides

- cpu
- meminfo
- filesystem
- diskstats
- netdev
- loadavg
- xfs

## Limitations

Treize collecteurs retournent encore la valeur 0.
Leur compatibilite avec WSL2 reste a examiner.
Aucun de ces collecteurs n'a ete desactive.

Les erreurs Swarm liees a l'absence de quorum
constituent un probleme distinct.

## Reproductibilite

Fichier : monitoring/node-exporter-worker2.compose.yml

Validation Docker Compose : code 0.

Le conteneur actif a ete deploye avec docker run.
Le fichier Compose est valide mais non deploye.

L'ancien conteneur est conserve comme sauvegarde.
Aucun volume ni historique Prometheus supprime.
