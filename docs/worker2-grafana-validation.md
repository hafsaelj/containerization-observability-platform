# Worker 2 - Deploiement et validation Grafana

Responsable : Tasnim
Date : 16/12/2026

## Deploiement

- Grafana 13.4.0.
- Conteneur : bdia-grafana.
- Compose independant : grafana-worker2.compose.yml.
- Mode reseau : host.
- Interface locale : http://127.0.0.1:3000.
- Authentification obligatoire.
- Inscription et acces anonyme desactives.
- Politique de redemarrage : unless-stopped.

## Integration Prometheus

- Datasource : Prometheus.
- URL : http://100.114.242.8:9090.
- UID : bdia-prometheus.
- Datasource par defaut.
- Requete PromQL up executee avec succes.
- Aucun second Prometheus deploye.

## Dashboard

Dashboard : BDIA - Infrastructure Monitoring.

Panneaux verifies :
- Disponibilite des agents.
- Utilisation CPU.
- Utilisation RAM.
- Utilisation disque Linux.

## Resultats du monitoring

- Prometheus : UP.
- Node Exporter Worker 2 : UP.
- cAdvisor : UP.
- Coroot Node Agent : UP.
- Manager 1 : UP.
- Manager 2 : DOWN lors du test.
- Total : 5/6 cibles UP.
- Cibles locales : 4/4 UP.

## Persistance

- Volume permanent : /var/lib/grafana.
- Provisioning monte depuis le depot.
- Dashboards montes depuis le depot.
- Politique unless-stopped confirmee.
- Persistance apres redemarrage a tester.

## Validation finale

- Interface Windows accessible.
- Authentification reussie.
- API health : database ok.
- Dashboard avec metriques reelles.
- Prometheus existant toujours operationnel.
- Aucun secret publie dans Git.

Grafana operationnel.
