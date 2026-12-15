# Worker 2 - Tasnim - C39 a C43

Date : 15/12/2026

## C39 - Diagnostic GlusterFS
- Glusterd actif.
- Port TCP 24007 en ecoute IPv4.
- Aucun peer ni volume GlusterFS.

## C40 - Securisation du pare-feu
- Table inet bdia_gluster creee.
- Localhost autorise sur TCP 24007.
- Hafsa (100.99.192.23) autorisee via tailscale0.
- Safa (100.100.167.40) autorisee via tailscale0.
- Autres sources bloquees sur TCP 24007.
- Doublons detectes puis supprimes.
- Quatre regles finales.
- Export : storage/worker2-gluster-firewall.nft

## C41 - Communication avec Manager 2
- TCP 24007 : succes apres un premier refus.
- TCP 9100 : succes.

## C42 - Verification des services
- Docker : 6 conteneurs actifs.
- Prometheus : Ready.
- sum(up) = 6.
- Nginx 8085 : HTTP 200 OK.
- Apache 8086 : HTTP 200 OK.

## C43 - Verification du stockage
- Disque : /srv/gluster/brick1.img
- Loop device actuel : /dev/loop1
- Montage : /bricks/bdia
- Format : XFS, lecture/ecriture.
- UUID : ea9392a4-b56e-418e-b4a8-dc28949f9624
- Fstab et dependances systemd corrects.
- Brick present et vide.

## Travaux restants
- Persistance des regles nftables.
- Verification des connexions entrantes des managers.
- Test de persistance apres redemarrage.
- Creation collective du volume GlusterFS.

Aucun redemarrage ni demontage effectue.
Le service nftables est disabled et inactive.
Les regles sont actuellement actives dans le noyau.
