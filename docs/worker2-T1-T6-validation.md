# Worker 2 - Diagnostics T1 a T6

Date : 16 decembre 2026
Responsable : Tasnim

## T1 - Monitoring

- 9 conteneurs actifs.
- 7 composants de monitoring.
- 2 conteneurs de test Harbor.
- 12 GiB de RAM disponible.
- Swap non utilise.
- Grafana : 895.3 MiB / 1 GiB (87.44 %).
- Grafana database OK.
- OOMKilled=false.
- RestartCount=0.
- Deux chemins API non supportes par le plugin Prometheus.
- Consommation memoire Grafana a surveiller.

## T2 - Prometheus

- 6/6 targets UP.
- Aucune alerte active.
- Quatre regles inactive et health OK.

## T3 - GlusterFS

- Version 11.2.
- Glusterd active et enabled.
- Montage XFS en lecture/ecriture.
- Brick vide et disponible.
- 4.9 GiB disponibles.
- Checksum OK.
- Aucun peer ni volume distribue.

## T4 - Pare-feu

- Service bdia-gluster-firewall active et enabled.
- TCP 24007 autorise pour localhost, M1 et M2.
- Worker1 non autorise actuellement.
- Glusterd ecoute sur 0.0.0.0:24007.
- Base-port 49152 commente.
- Max-port 60999.
- Ports ephemeres : 32768-60999.
- Aucun port reserve actuellement.
- Configuration commune des ports a valider.

## T5 - Connectivite

Manager2 :
- Tailscale direct : 102 ms.
- TCP 24007 : connexion reussie.

Worker1 :
- Tailscale direct : 164 ms.
- TCP 24007 : Connection refused.

## T6 - Integration Worker1

- Port 9100 inaccessible.
- HTTP 000.
- Integration Prometheus en attente.
- Cause exacte a verifier sur Worker1.

## Conclusion

Monitoring local operationnel.
Diagnostics T1 a T5 termines.
T6 depend de la disponibilite de Node Exporter
sur Worker1.

Aucune configuration systeme modifiee
pendant ces diagnostics.
