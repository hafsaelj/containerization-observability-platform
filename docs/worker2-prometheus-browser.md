# Worker 2 - Acces local permanent a Prometheus

Date : 16 decembre 2026
Responsable : Tasnim

## Probleme initial

Prometheus ecoute sur 100.114.242.8:9090.
Le proxy localhost precedent etait transitoire
et pouvait disparaitre apres un arret WSL2.

## Solution

Creation de deux unites systemd permanentes :

- bdia-prometheus-local.socket
- bdia-prometheus-local.service

Ecoute locale : 127.0.0.1:9090.
Destination : 100.114.242.8:9090.

Le proxy utilise systemd-socket-proxyd.
Aucune nouvelle exposition sur les interfaces distantes.

## Validation

- Syntaxe systemd validee : code 0.
- Socket enabled et active.
- Service proxy running.
- Prometheus localhost : Ready.
- Prometheus Tailscale : Ready.
- PID Prometheus inchange : 2571.
- Neuf conteneurs actifs.
- Six targets Prometheus UP.
- Consommation RAM du proxy : 1.6 MiB.

## Limites

La persistance est configuree via systemd.
Le demarrage automatique apres un arret complet
de WSL2 reste a tester ulterieurement.

Aucun redemarrage de Prometheus.
Aucune suppression de donnees.
