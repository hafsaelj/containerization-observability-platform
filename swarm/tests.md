# Tests de validation du cluster Docker Swarm

Date : 14 decembre 2026

## 1. Communication Tailscale

- Communication entre les quatre noeuds.
- Verification des adresses IP privees.
- Tests de connectivite entre les machines.

Resultat : valide.

## 2. Validation du cluster

- Deux managers et deux workers.
- Quatre noeuds en etat Ready.
- Manager1 en mode Drain.
- Quorum disponible.

Resultat : valide.

## 3. Deploiement Nginx

- Image : nginx:alpine.
- Nombre de replicas : 3.
- Un replica maximum par noeud.
- Reseau : bdia-network.
- Port publie : 8080.

Resultat : 3/3 replicas operationnels.

## 4. Communication Overlay

Six tests ping entre les trois conteneurs.

| Source | Destination | Latence moyenne | Perte |
|--------|-------------|-----------------|-------|
| manager2 | worker1 | 153.861 ms | 0% |
| manager2 | worker2 | 123.454 ms | 0% |
| worker1 | manager2 | 174.777 ms | 0% |
| worker1 | worker2 | 183.898 ms | 0% |
| worker2 | manager2 | 50.320 ms | 0% |
| worker2 | worker1 | 248.275 ms | 0% |

Resultat : communication Overlay validee.

## 5. Communication HTTP

Trois tests HTTP entre les conteneurs Nginx.

Resultat : valide.

## 6. Routing Mesh

Acces au service Nginx via le port 8080
des quatre noeuds du cluster.

Resultat : valide.

## 7. Recuperation automatique

Arret force d'un conteneur Nginx sur worker2.

Docker Swarm a automatiquement cree
un nouveau conteneur de remplacement.

Resultat : retour a 3/3 replicas.

## 8. Persistance apres redemarrage

Verification effectuee le 15 decembre 2026.

- Docker actif.
- Tailscale actif.
- Configuration Swarm conservee.
- Reseau Overlay conserve.
- Quorum disponible.

Resultat : persistance validee sur manager1.

La persistance de worker2 sous WSL2
reste a verifier apres un redemarrage complet.

## 9. Limites identifiees

- Absence de tolerance aux pannes des managers.
- Latence variable entre les noeuds.
- Dependance aux connexions Internet.

## Conclusion

Les tests fonctionnels de la phase 1
ont ete realises avec succes.
