# Worker 2 - Validation finale des ressources et services

Responsable : Tasnim
Date : 16 decembre 2026

## 1. Ressources disponibles

- CPU : 8 processeurs logiques.
- Processeur : Intel Core i5-1145G7.
- RAM totale : 15.43 GiB.
- RAM disponible avant retour du cluster : 13 GiB.
- RAM disponible apres retour du cluster : 12 GiB.
- Swap : 4 GiB, aucune utilisation.
- Charge systeme mesuree : 0.15, 0.27, 0.40.
- Stockage Windows disponible : 304 GiB.
- Stockage Ubuntu virtuel disponible : 948 GiB.
- Stockage XFS disponible : 4.9 GiB.

## 2. Consommation du monitoring

- Sept conteneurs de monitoring actifs.
- Consommation RAM cumulee : environ 2.35 GiB.
- Consommation CPU Docker instantanee : 12.57 %.
- Grafana utilise 89.5 % de sa limite RAM.
- Consommation Grafana a surveiller.
- Aucun swap utilise.

## 3. Dimensionnement propose pour Real Estate

MySQL :
- Reservation RAM : 1 GiB.
- Limite RAM : 2 GiB.
- Limite CPU : 2 vCPU.

Frontend, un replica :
- Reservation RAM : 256 MiB.
- Limite RAM : 512 MiB.
- Limite CPU : 1 vCPU.

La capacite disponible est favorable.
Ce dimensionnement reste a valider par un test de charge.

## 4. Retablissement du cluster

- Manager 2 de nouveau accessible.
- Quatre noeuds connectes au reseau Tailscale.
- Worker 2 : Swarm active.
- Neuf conteneurs actifs apres retour du cluster.
- Sept composants de monitoring.
- Deux conteneurs de test Harbor.
- Etat Ready des autres noeuds a confirmer par un manager.

## 5. Validation Prometheus

Avant le retour de Manager 2 :
- 5/6 targets UP.
- InstanceDown firing.

Apres le retour de Manager 2 :
- 6/6 targets UP.
- InstanceDown inactive.
- HighCPUUsage inactive.
- HighMemoryUsage inactive.
- HighDiskUsage inactive.
- Health OK pour les quatre regles.

Cycle naturel InstanceDown valide :
Pending -> Firing -> Inactive.

Aucune modification des seuils pour obtenir la resolution.
Notifications Alertmanager non validees.

## 6. Validation Harbor

- Nginx : HTTP 200 sur le port 8085.
- Apache : HTTP 200 sur le port 8086.
- Registry Harbor HTTPS : Pong.
- Certificat CA accepte.
- Retour automatique des deux services Swarm.
- Nouveau telechargement des images non demontre.

## 7. Validation GlusterFS

- Glusterd actif lors du controle local.
- Montage XFS operationnel en lecture/ecriture.
- Brick /bricks/bdia/brick present.
- Checksum du fichier de persistance OK.
- Aucun peer configure.
- Aucun volume distribue cree.

La configuration distribuee reste a coordonner
avec les autres membres de l'equipe.

## 8. Correction de la detection Coroot

Apres le remplacement de Node Exporter,
Coroot conservait les informations de l'ancien conteneur.

Constats :
- Node Exporter HTTP 200.
- Target Prometheus UP.
- Metriques de ressources Coroot incompletes.

Correction :
- Redemarrage controle de Coroot Node Agent.
- Nouvelle image Node Exporter reconnue par digest.
- Metriques CPU et RAM de nouveau disponibles.
- Disparition de l'avertissement Node Exporter.
- Aucun changement de seuil d'alerte.
- Cause interne exacte non determinee.

## 9. Conclusion

Worker 2 est operationnel pour le monitoring
et dispose de ressources favorables pour accueillir
MySQL et un replica frontend.

Le deploiement applicatif, les tests de charge
et le stockage distribue restent a valider
en coordination avec l'equipe.
