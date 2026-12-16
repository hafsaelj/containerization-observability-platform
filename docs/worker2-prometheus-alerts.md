# Worker 2 - Activation des alertes Prometheus

Responsable : Tasnim
Date : 16/12/2026

## Coordination

- Accord de Safa obtenu avant modification.
- Configuration initiale sauvegardee.
- Aucun changement du cluster Docker Swarm.

## Regles activees

- InstanceDown : up == 0 pendant 2 minutes.
- HighCPUUsage : CPU > 80 % pendant 5 minutes.
- HighMemoryUsage : RAM > 85 % pendant 5 minutes.
- HighDiskUsage : disque > 85 % pendant 5 minutes.

## Validation technique

- Promtool : 4 regles valides.
- Configuration Docker Compose valide.
- Ajout de rule_files dans prometheus.yml.
- Montage du dossier rules en lecture seule.
- Reprise du volume historique Prometheus.
- Rechargement des regles via SIGHUP.

## Adaptation WSL2

Le montage des en-tetes du noyau WSL2 sur
/dev/sdb est occupe a 100 % mais en lecture seule.

La regle HighDiskUsage exclut uniquement ce montage
systeme de Worker 2 lorsqu'il est en lecture seule.

La surveillance des autres disques reste active.

Stockage observe :
- Disque Ubuntu : 1 % utilise.
- Brick XFS GlusterFS : 3 % utilise.
- Disque Windows : 37 % utilise.

## Resultats

- InstanceDown : firing, health ok.
- HighCPUUsage : inactive, health ok.
- HighMemoryUsage : inactive, health ok.
- HighDiskUsage : inactive, health ok.

Transition Pending vers Firing observee.
Retour de HighDiskUsage a Inactive apres correction.

## Conservation des donnees

- Volume : monitoring_prometheus-data.
- Date de creation : 15/12/2026 14:41:02.
- Comparaison des requetes historiques avant/apres :
  fichiers JSON strictement identiques.
- Cibles avant modification : 5/6 UP.
- Cibles apres modification : 5/6 UP.
- Manager 2 reste inaccessible.

## Services

- Prometheus operationnel.
- Grafana 13.4.0 : database ok.
- Coroot : HTTP 200.
- Sept conteneurs de monitoring actifs.

## Validations restantes

- Retour naturel de InstanceDown a Inactive.
- Notifications externes via Alertmanager non validees.
- Test de persistance apres redemarrage complet.
- Integration de Real Estate.
- Validation distribuee avec les autres membres.
