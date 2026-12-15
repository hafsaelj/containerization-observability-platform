# Worker 2 - Integration Harbor

Responsable : Tasnim
Date : 15/12/2026

## Configuration

- Worker 2 : 100.114.242.8
- Registry Harbor : 100.99.192.23
- Projet Harbor : bdia
- Docker Engine natif sous Ubuntu WSL2

## Certificat TLS

- Certificat recupere via SCP.
- Empreinte SHA-256 verifiee.
- Empreinte conforme :

AF:C9:FC:68:82:E3:03:1A:8A:19:86:84:C0:41:63:DB:AD:9D:EA:18:23:B7:60:35:52:A2:EB:7F:51:86:88:CA

- Installation :

/etc/docker/certs.d/100.99.192.23/ca.crt

- Permissions : 644.
- Test HTTPS : Pong.
- Aucun contournement TLS utilise.

## Authentification Harbor

- Compte robot : robot$bdia+deployer
- Resultat : Login Succeeded.
- Aucun secret publie dans Git.

## Recuperation de l'image

Image : 100.99.192.23/bdia/nginx:v1

Architecture : linux/amd64

Digest :
sha256:fce2b71d84902b403d4049ba71a7d04131a6f22e9d3229bca6bbd9e9bb367b3e

Docker pull reussi.
Image locale deja a jour.

## Diagnostic reseau

- UDP disponible lors du netcheck.
- IPv4 disponible.
- MappingVariesByDestIP : false lors du netcheck.
- CaptivePortal : false.
- DERP Madrid : 41,2 ms.
- Routage via tailscale0, table 52.
- Aucun blocage HTTPS identifie dans le pare-feu local.
- Quatre regles bdia_gluster conservees.

## Test de stabilite

Date : 15/12/2026
Debut : 18:27:37
Dernier test : 18:28:28

- Pings Tailscale : 10/10 reussis.
- Requetes HTTPS Harbor : 10/10 reussies.
- Echecs : 0.
- Connexions directes : 10/10.

Latences en ms :
67, 17, 358, 6, 11, 41, 9, 9, 83, 4.

- Minimum : 4 ms.
- Maximum : 358 ms.
- Moyenne : 60,5 ms.

## Incidents observes dans les journaux

- Blocage UDP temporaire.
- Timeouts TCP vers les managers.
- Erreur DNS.
- Timeout puis reconnexion DERP Madrid.
- Changements des endpoints reseau.
- Timeouts repetes du serveur de coordination.
- Worker 2 affiche offline malgre les connexions
  directes fonctionnelles.

La cause initiale exacte reste non confirmee.

## Conclusion

Integration Harbor validee.
Certificat, HTTPS, authentification et pull reussis.
Communication stable pendant le test court.
Stabilite du serveur de coordination a surveiller.

Aucun redemarrage Docker ou WSL2 effectue.
Aucune modification du pare-feu pendant le diagnostic.
Aucun secret ni journal brut publie.

## Travaux restants

- Surveillance Tailscale.
- Persistance automatique du pare-feu GlusterFS.
- Test controle apres redemarrage complet de WSL2.

## Verification des images privees et placement Swarm

- Nginx et Apache presents sur Worker 2.
- Architecture des deux images : linux/amd64.
- Les deux images sont utilisees.

Digest Nginx :
sha256:fce2b71d84902b403d4049ba71a7d04131a6f22e9d3229bca6bbd9e9bb367b3e

Digest Nginx conforme au digest attendu.

Digest Apache :
sha256:2fa9a1c520a1ac027b0d1b7fa643adf1a0e379377707380edddecc5c00e02ac6

Conteneurs Swarm actifs sur Worker 2 :
- harbor-nginx-test
- harbor-auto-pull-test

Les deux conteneurs etaient actifs depuis 26 minutes.

La presence et le placement sont confirmes.
La preuve formelle du telechargement automatique
par Swarm reste a retrouver.

Le digest Apache reste a comparer avec Harbor.

Aucune image supprimee.
Aucun redemarrage effectue.
