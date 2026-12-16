# Worker 2 - Validation du redemarrage

Responsable : Tasnim
Date : 16/12/2026

## Persistance du pare-feu

- Premier redemarrage : table bdia_gluster absente.
- Restauration des quatre regles sauvegardees.
- Configuration permanente :
  /etc/bdia/gluster-firewall.nft
- Service bdia-gluster-firewall.service cree.
- Service enabled et active (exited).
- Chargement nftables : SUCCESS.
- Dependances Glusterd vers le pare-feu et XFS.
- Rechargement automatique confirme a 10:46:29.
- Quatre regles presentes sans doublons.
- Tables Docker et Tailscale conservees.
- Aucun flush global des regles.

## Persistance du stockage

- Montage XFS automatique : /bricks/bdia.
- Capacite : 5 Gio.
- Disponible : 4.9 Gio.
- UUID : ea9392a4-b56e-418e-b4a8-dc28949f9624
- Checksum SHA-256 : OK.
- Donnees conservees.

## Services locaux

- Docker : active.
- Tailscale : active.
- Glusterd : active.
- BPF : active.
- Pare-feu BDIA : active.

## Monitoring

- Prometheus : UP.
- Node Exporter : UP.
- cAdvisor : UP, healthy.
- Coroot Node Agent : UP.
- Cibles locales : 4/4 UP.
- Cibles distantes : 0/2 UP.

## Tailscale

- BackendState : Running.
- Health : [].

## Limites de validation

- Uptime du noyau WSL2 conserve lors du second test.
- Redemarrage des services et restauration
  automatique du pare-feu confirmes.
- Swarm pending lors du dernier controle.
- Managers indisponibles.
- Validation collective encore necessaire.
- Aucun volume GlusterFS distribue cree.
- Grafana, Coroot complet et alertes a confirmer.

## Conclusion

Preparation locale et persistance validees
dans les conditions du test effectue.
