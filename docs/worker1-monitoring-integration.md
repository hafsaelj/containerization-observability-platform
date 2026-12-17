# Integration de Worker 1 dans le monitoring BDIA

Date : 17 decembre 2026
Responsable : Tasnim

## Configuration

- Worker1 : 100.114.74.6
- Node Exporter : 1.10.2
- Port TCP : 9100
- Endpoint /metrics : HTTP 200
- Job Prometheus : node-exporter
- Label : node=worker1

## Procedure

- Sauvegarde de la configuration Prometheus.
- Ajout de Worker1 aux static_configs.
- Validation promtool : code 0.
- Quatre regles d'alerte valides.
- Rechargement a chaud par signal SIGHUP.
- Aucun redemarrage de Prometheus.
- Aucune suppression de donnees.

## Resultats Prometheus

- Avant integration : 6/6 targets UP.
- Apres integration : 7/7 targets UP.
- Node Exporter : 4/4 targets UP.
- Reload successful : 1.

## Validation Grafana

Les quatre machines apparaissent dans les
graphiques suivants :

- Disponibilite des agents.
- Utilisation CPU.
- Utilisation RAM.
- Utilisation disque Linux.
- Trafic reseau entrant.
- Trafic reseau sortant.

Les metriques des conteneurs Docker restent
actuellement collectees sur Worker2.

## Persistance Worker2

Apres reprise du 17 decembre :

- Sept conteneurs de monitoring actifs.
- Cinq services systeme actifs.
- Proxy Prometheus permanent active automatiquement.
- DNS fonctionnel.
- Montage XFS operationnel.
- Checksum de persistance OK.

## Conclusion

Integration de Worker1 dans Prometheus et
Grafana validee avec succes.

Le monitoring systeme couvre les quatre noeuds.
Le stockage distribue et les validations Swarm
restent a traiter collectivement.
