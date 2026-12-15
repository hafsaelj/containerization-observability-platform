# Monitoring — Tests de validation

## 1. Architecture

Le serveur Prometheus est déployé sur worker2 et accessible via le réseau privé Tailscale.

- Prometheus : 100.114.242.8:9090
- Intervalle de collecte : 15 secondes
- Rétention des données : 7 jours
- Stockage : volume Docker local
- Limite mémoire : 1 Gio

## 2. Tests validés

| Test | Résultat |
|---|---|
| Démarrage Prometheus | SUCCESS |
| Health check | HTTP 200 |
| Readiness check | HTTP 200 |
| Collecte Node Exporter worker2 | UP |
| Collecte cAdvisor worker2 | UP |
| Collecte Coroot Node Agent worker2 | UP |
| Collecte des métriques Prometheus | UP |
| Accès distant depuis manager1 | SUCCESS |
| Node Exporter manager1 — CPU, RAM, disque | SUCCESS |

## 3. Problème rencontré

Un crash SIGBUS est survenu avec le plugin Docker Compose provenant de Docker Desktop dans WSL2.

Solution : utilisation du plugin Docker Compose natif Ubuntu, version 2.40.3, avec le moteur Docker local.

Le serveur Prometheus a ensuite démarré correctement.

## 4. Tests restants

- Intégration Node Exporter manager1.
- Intégration Node Exporter manager2.
- Réintégration worker1.
- Déploiement Coroot Server.
- Intégration Grafana si retenue dans le périmètre final.
- Tests de persistance et de résilience.

## 5. Validation du monitoring des applications Docker Swarm

Les métriques des applications sont collectées par cAdvisor, stockées dans Prometheus et consultables à distance depuis manager1 via Tailscale.

| Service | RAM (Mio) | CPU (% d'un cœur) | Conteneurs observés |
|---|---:|---:|---:|
| harbor-nginx-test | 7,53 | 0 | 1 |
| harbor-auto-pull-test | 4,91 | 0,0063 | 1 |

Les trois requêtes PromQL ont été exécutées avec succès.

Métriques utilisées :

- `container_memory_usage_bytes`
- `container_cpu_usage_seconds_total`
- `container_last_seen`

Label utilisé pour identifier les services Docker Swarm :

`container_label_com_docker_swarm_service_name`

Conclusion : la collecte centralisée des métriques des applications Docker Swarm est fonctionnelle. Ces mesures constituent un état de référence à faible charge, avant les futurs tests de performance et de résilience.
