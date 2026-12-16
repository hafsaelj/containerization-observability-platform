# Worker 2 - Validation finale de persistance

Responsable : Tasnim
Date : 16/12/2026
Environnement : Ubuntu WSL2

## Premier test

- Redemarrage controle de la distribution Ubuntu.
- Six conteneurs sur sept redemarres automatiquement.
- Prometheus reste arrete avec ExitCode 0.
- OOMKilled : False.
- HasBeenManuallyStopped : True.
- Volume historique conserve.

## Diagnostic

Docker considerait Prometheus comme arrete manuellement.
La politique unless-stopped empechait sa reprise.

Cause probable :
Utilisation precedente de docker kill --signal=SIGHUP.
Cette cause reste une hypothese.

## Correction

- Relance du conteneur Prometheus existant.
- HasBeenManuallyStopped repasse a False.
- Conservation de la politique unless-stopped.
- Conservation de la configuration et des volumes.
- Aucun changement du cluster Swarm.

## Deuxieme test

- Sept conteneurs sur sept redemarres automatiquement.
- Prometheus Server is Ready.
- HasBeenManuallyStopped : False.
- cAdvisor : healthy.

## Services systemd

Tous actifs apres redemarrage :
- Docker
- Tailscale
- Glusterd
- bdia-gluster-firewall
- bdia-bpf

## Stockage et securite

- Montage XFS /bricks/bdia restaure automatiquement.
- Fichier persistence-test.txt : checksum OK.
- Quatre regles de pare-feu GlusterFS restaurees.

## Volumes Docker

- monitoring_prometheus-data
- bdia-grafana_grafana_data
- bdia-coroot_coroot_data
- bdia-coroot_clickhouse_data

Les quatre volumes sont conserves.

## Historique Prometheus

Les resultats de la requete historique up avant
et apres les deux redemarrages sont identiques.

## Alertes

- InstanceDown : firing, health ok.
- HighCPUUsage : inactive, health ok.
- HighMemoryUsage : inactive, health ok.
- HighDiskUsage : inactive, health ok.

## Interfaces

- Grafana 13.4.0 : database ok.
- Coroot : HTTP 200.
- Prometheus : Ready.

## Precautions

Eviter docker kill --signal=SIGHUP pour recharger
Prometheus tant que son comportement vis-a-vis
de la politique de redemarrage n'est pas clarifie.

## Conclusion et limites

La reprise automatique des sept conteneurs est validee.
La persistance locale XFS, du pare-feu et des metriques
historiques comparees est validee.

Le test concerne le redemarrage de la distribution
Ubuntu WSL2, pas un redemarrage complet de Windows.

La conservation individuelle des anciens logs,
traces et profils reste a verifier.

Les notifications Alertmanager, le retour naturel
de InstanceDown a Inactive et les validations
distribuees restent a effectuer.

## Validation complementaire des quatre piliers

### Metriques

Les requetes historiques Prometheus comparees
avant et apres les redemarrages sont identiques.

### Logs

Les logs historiques sont accessibles dans Coroot.
Recherche validee :
The swarm does not have a leader

Des messages anterieurs aux redemarrages
sont toujours disponibles.

### Traces OpenTelemetry

Service : bdia-tracing-test
Operation : validation-worker2

- 5 traces historiques retrouvees sur 5.
- Toutes les traces de test sont OK.
- Durees : 203, 203, 203, 203 et 256 ms.

Trace individuelle verifiee :
2f82b18f401735009d8a0cb8bf79645a

- Date : 16/12/2026 13:05:29.106
- Span parent : validation-worker2, 202.54 ms.
- Span enfant : test-operation, 200.16 ms.
- Identifiant et durees conserves.

### Profilage CPU eBPF

Application : bdia-prometheus
Instance : bdia-prometheus@worker2

Flame Graph historique accessible pour la periode
du 16/12/2026 de 13h00 a 13h30.

Les piles d'appels des fonctions Go et Prometheus
sont toujours consultables apres redemarrage.

### Conclusion complementaire

La persistance historique des quatre piliers
est validee sur les donnees testees.

Cette validation ne garantit pas la conservation
exhaustive de tous les enregistrements ClickHouse.
