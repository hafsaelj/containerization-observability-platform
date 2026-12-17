# Preparation GlusterFS Worker2 - Data Brick 2

Date : 17 decembre 2026
Responsable : Tasnim

## Architecture collective validee

- Manager2 Hafsa : Data brick 1
  100.99.192.23:/bricks/bdia/brick
- Worker2 Tasnim : Data brick 2
  100.114.242.8:/bricks/bdia/brick
- Worker1 Ilham : Arbiter brick
  100.114.74.6:/srv/gluster/brick
- Manager1 Safa : Client GlusterFS
  Montage prevu : /mnt/bdia-volume

Volume prevu : Replica 3 avec Arbiter 1.

## Compatibilite

- Manager2 : GlusterFS 11.1
- Worker2 : GlusterFS 11.2
- Worker1 : GlusterFS 11.2
- Manager1 : Client GlusterFS 11.1

Les trois serveurs presentent :

- cluster.op-version : 110000
- cluster.max-op-version : 110000

Aucune modification des versions installees.

## Configuration Worker2

- Port de gestion TCP : 24007
- Base-port : 49152
- Max-port : 49200
- Reservation persistante : 49152-49200
- Pare-feu nftables dedie : bdia_gluster
- Acces limite aux IP Tailscale autorisees
- Acces localhost autorise
- Service pare-feu actif et enabled
- Glusterd actif et enabled

## Stockage

- Systeme de fichiers : XFS
- Montage : /bricks/bdia
- Brick : /bricks/bdia/brick
- Capacite : 5 Gio
- Espace disponible : environ 4.9 Gio
- Brick vide avant creation du volume
- Checksum de persistance : OK

## Validation reseau

Trois series de tests effectuees le 17 decembre
2026 entre 13h38 et 13h39.

- GlusterFS Manager2 : 3/3
- GlusterFS Worker1 : 3/3
- Swarm Manager1 : 3/3
- Swarm Manager2 : 3/3
- Swarm Worker1 : 3/3

Total : 15/15 connexions TCP reussies.

Manager2 vers Worker2 : connexion TCP 24007
confirmee par Hafsa.

## Monitoring

- Prometheus : 7/7 targets UP
- Quatre machines supervisees
- Docker Swarm : active
- Monitoring non interrompu par les modifications

## Points de vigilance

- Avertissement intermittent de synchronisation
  avec le serveur de coordination Tailscale.
- Connectivite fonctionnelle pendant les tests,
  sans garantie de stabilite a long terme.
- Connexion locale Prometheus utilisant encore
  le port 49184 lors du dernier controle.
- Les ports des bricks seront valides apres
  leur demarrage.

## Etat final de cette preparation

Configuration locale Worker2 terminee.

Restent a valider collectivement :

- Derniers tests bidirectionnels.
- Trusted storage pool.
- Creation du volume avec arbitre.
- Demarrage et montage du volume.
- Tests de replication, quorum et resilience.

Aucun volume GlusterFS distribue n'a encore
ete cree au moment de cette documentation.

## Mise a jour collective

- Worker1 vers Manager2 : TCP 24007 PASS.
- Worker1 vers Worker2 : TCP 24007 PASS.
- Les neuf connexions de la matrice collective
  TCP 24007 sont confirmees : 9/9 PASS.
- Le role Arbiter de Worker1 est confirme.
- La creation du volume reste a effectuer.
- Les ports des bricks restent a valider.
