# Worker 2 - Tasnim - C45 et C46

Date : 15/12/2026

## Autorisation
- B38 validee par Hafsa.
- A61 validee par Safa.

## C45 - Test de persistance XFS

### Configuration du stockage
- Disque : /srv/gluster/brick1.img
- Capacite : 5 Gio
- Loop device : /dev/loop1
- Format : XFS
- Montage : /bricks/bdia
- Brick : /bricks/bdia/brick

### Procedure effectuee
- Verification des processus utilisant le disque.
- Creation du fichier temoin hors du brick.
- Calcul du checksum SHA-256.
- Arret controle de Glusterd.
- Demontage normal du stockage XFS.
- Remontage via /etc/fstab.
- Verification de l'integrite du fichier temoin.
- Remise en service de Glusterd.

### UUID avant et apres
ea9392a4-b56e-418e-b4a8-dc28949f9624

Resultat : UUID identique.

### Fichier temoin
/bricks/bdia/persistence-test.txt

### SHA-256 avant remontage
41d031b530aa6703969b193d20ca1cd1ec0ac7a49996d18c06f43406cb9ee1c1

### SHA-256 apres remontage
41d031b530aa6703969b193d20ca1cd1ec0ac7a49996d18c06f43406cb9ee1c1

Resultat : checksums identiques.
Verification sha256sum : OK.

### Etat final du stockage
- XFS monte en lecture/ecriture.
- 4,9 Gio disponibles.
- Brick present.
- Glusterd actif.
- TCP 24007 en ecoute.
- 0 peer et aucun volume GlusterFS.
- Quatre regles nftables conservees.

## C46 - Validation des services

- Docker : active.
- Six conteneurs operationnels.
- Docker Swarm : active.
- Tailscale : active.
- Prometheus : Ready.
- Prometheus : 6/6 targets UP au controle final.
- Aucune erreur de collecte au controle final.
- Nginx 8085 : HTTP 200 OK.
- Apache 8086 : HTTP 200 OK.
- Hafsa TCP 24007 : succes.
- Hafsa TCP 9100 : succes.

### Incident temporaire
Lors du premier controle C46 :
- Node Exporter Manager 2 : DOWN.
- TCP 24007 vers Manager 2 : timeout.

Lors du second controle :
- Connexion Tailscale directe retablie.
- TCP 24007 et 9100 accessibles.
- Toutes les cibles Prometheus UP.

Cause exacte de l'incident non confirmee.

## Conclusion
C45 et C46 validees selon les controles effectues.
Le fichier temoin est intact apres remontage.
Aucun redemarrage de Docker ou WSL2 effectue.

## Travaux restants
- Confirmation du statut C44.
- Persistance automatique du pare-feu.
- Test apres redemarrage complet de WSL2.
- Creation collective du volume GlusterFS.
- Tests de replication.
