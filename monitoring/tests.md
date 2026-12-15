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

