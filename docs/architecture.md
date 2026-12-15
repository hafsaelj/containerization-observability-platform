# Architecture de la plateforme

## 1. Objectif

Mettre en place une infrastructure distribuee de
conteneurisation, de stockage et d'observabilite.

## 2. Composants

- Docker Swarm : orchestration des conteneurs.
- Tailscale : communication privee entre les noeuds.
- Harbor : registre prive des images Docker.
- GlusterFS : stockage distribue.
- Prometheus : collecte des metriques.
- Coroot : observabilite des applications.

## 3. Architecture du cluster

| Noeud | Responsable | Role | Disponibilite |
|-------|-------------|------|---------------|
| manager1 | Safa | Manager | Drain |
| manager2 | Hafsa | Manager | Drain |
| worker1 | Ilham | Worker | Active |
| worker2 | Tasnim | Worker | Active |

## 4. Configuration reseau

- Reseau prive : Tailscale.
- Reseau Docker : bdia-network.
- Driver : overlay.
- Scope : swarm.
- Sous-reseau : 10.0.1.0/24.
- Gateway : 10.0.1.1.
- Attachable : true.

## 5. Choix techniques

Manager1 est configure en mode Drain afin de
reserver ses ressources a la gestion du cluster.

Tailscale permet aux machines de communiquer
sans etre connectees au meme reseau local.

## 6. Limites

Le cluster contient deux managers.
Les deux doivent etre disponibles pour maintenir
le quorum et administrer le cluster.

La latence reseau depend de la qualite des
connexions Internet et des connexions Tailscale.

## 7. Etat du projet

## 7. Etat du projet

- Docker Swarm : valide.
- Tailscale : operationnel.
- Harbor : deploye et valide en HTTPS.
- Deploiement des images privees : valide.
- Routing Mesh : valide.
- GlusterFS : installation et configuration en cours.
- Prometheus : configuration preparee.
- Coroot Node Agent : operationnel sur worker2.
- Coroot Server : a deployer.
