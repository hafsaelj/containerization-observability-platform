# Worker 2 - Validation Coroot et ClickHouse

Responsable : Tasnim
Date : 16/12/2026

## Composants deployes

- Coroot Community Edition 1.30.2.
- ClickHouse 24.3.18.7.
- Coroot Node Agent avec image fixee par digest.
- Prometheus existant conserve.
- Grafana 13.4.0 conserve.

## Architecture

- Coroot Server : localhost:8080.
- Coroot Node Agent : localhost:8082.
- ClickHouse : port interne 9000.
- Reseau Docker : bdia-coroot_coroot-network.
- Aucun port ClickHouse publie.
- Aucun second Prometheus deploye.

## Validation des quatre piliers

### Metriques

- Collecte Prometheus operationnelle.
- Node Exporter et cAdvisor operationnels.
- Dashboard Grafana BDIA valide.

### Logs

- Centralisation des journaux systeme validee.
- Detection des erreurs Docker Swarm.
- 4038 entrees enregistrees lors du premier controle.
- Passage de 5954 a 6018 logs apres rotation API.

### Traces

- SDK OpenTelemetry Python 1.46.1.
- Service de test : bdia-tracing-test.
- Cinq traces recues avec statut OK.
- Duree moyenne : 213.6 ms.
- Relation parent-enfant validee.
- Span parent : validation-worker2.
- Span enfant : test-operation.

### Profilage

- Profilage CPU eBPF fonctionnel sous WSL2.
- Flame Graph Prometheus valide.
- 78 enregistrements de profils.
- 17696 echantillons de profilage.
- 6593 enregistrements de stacks.

## Securite

- Authentification Coroot active.
- Rotation de la cle API effectuee.
- Continuite de la collecte confirmee.
- Fichier secret hors du depot Git.
- Permissions du fichier secret : 600.
- Aucune cle API a publier dans GitHub.

## Persistance

- Volumes permanents Coroot et ClickHouse.
- Politique de redemarrage unless-stopped.
- Test apres redemarrage complet restant a effectuer.

## Configuration reproductible

- monitoring/coroot-worker2.compose.yml
- monitoring/coroot-agent-worker2.compose.yml

La configuration de l'agent a ete validee avec
Docker Compose config --quiet.

La migration de l'agent existant vers une gestion
effective par Compose reste a tester.

## Limites restantes

- Remote Write Prometheus non active.
- Metriques collectees en mode pull.
- Validation distribuee dependante des autres noeuds.
- Quorum Docker Swarm indisponible lors des tests.
- Attribution de certains echecs TCP a ClickHouse
  restant a expliquer.

Les quatre piliers de l'observabilite sont valides
sur Worker 2.
