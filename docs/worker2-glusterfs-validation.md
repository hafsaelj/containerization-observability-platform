# Worker 2 - Validation GlusterFS

Responsable : Tasnim
Date : 15/12/2026

## Validation reseau

Destination : Manager 2 (100.99.192.23)

- Paquets transmis : 100
- Paquets recus : 99
- Perte : 1 %
- Latence minimale : 4.004 ms
- Latence moyenne : 32.276 ms
- Latence maximale : 365.324 ms
- TCP 24007 : accessible
- TCP 7946 : accessible

## Stockage local

- GlusterFS : version 11.2
- Systeme de fichiers : XFS
- Peripherique : /dev/loop1
- Montage : /bricks/bdia
- Capacite : 5 Gio
- Disponible : 4.9 Gio
- Utilisation : 3 %
- Montage en lecture/ecriture valide.

## Service GlusterFS

- glusterd : active
- Number of Peers : 0
- No volumes present
- Port de gestion : 24007

## Pare-feu

- Table inet bdia_gluster presente.
- Quatre regles intactes.
- Acces TCP 24007 autorise aux deux managers
  via tailscale0 et aux connexions locales.
- Compteur DROP : 0 paquet.
- Persistance apres redemarrage non validee.

## Retablissement Tailscale

- BackendState : Running
- Health : []
- Avertissements de coordination disparus.
- Aucun nouveau timeout de coordination
  dans les journaux examines.
- Aucun redemarrage effectue.
- Cause initiale non confirmee.
- Stabilite reseau a long terme a surveiller.

## Conclusion

Preparation locale GlusterFS validee.
Aucun volume distribue cree.
Aucune modification systeme pendant les tests.

## Travaux restants

- Persistance automatique du pare-feu.
- Redemarrage controle de WSL2.
- Validation des services apres redemarrage.
- Formation du cluster GlusterFS avec l'equipe.
- Creation du volume et tests de replication.
