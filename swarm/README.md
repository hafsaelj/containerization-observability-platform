# Phase 1 - Docker Swarm

## Prerequis

- Quatre machines Linux.
- Docker Engine.
- Docker Compose.
- Tailscale.
- Connectivite entre les noeuds.

## 1. Verification des services

systemctl is-active docker
systemctl is-active tailscaled
tailscale status

## 2. Initialisation du cluster

Sur manager1 uniquement :

docker swarm init \
  --advertise-addr <MANAGER1_IP> \
  --data-path-addr <MANAGER1_IP> \
  --listen-addr <MANAGER1_IP>:2377

## 3. Ajout des managers et workers

Recuperer les commandes de jointure :

docker swarm join-token manager
docker swarm join-token worker

Utiliser les adresses Tailscale pour les
parametres advertise-addr et data-path-addr.

Les tokens ne doivent jamais etre publies.

## 4. Configuration de manager1

docker node update --availability drain manager1

## 5. Creation du reseau Overlay

docker network create \
  --driver overlay \
  --attachable bdia-network

## 6. Verification

docker node ls
docker network ls
docker network inspect bdia-network
docker service ls

## 7. Persistance

Activer le demarrage automatique :

systemctl enable docker
systemctl enable tailscaled

Ne pas quitter ou reinitialiser le Swarm
lors d'un simple redemarrage.
