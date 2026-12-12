# HANDOFF — état au 2026-12-12

## État actuel
- Référentiel : [CATALOGUE](docs/requirements/CATALOGUE.md), annexe du 11/11/2026, 21 h / 3 jours ; synthèse approuvée comme base de travail, original conservé côté pilotage privé.
- [ROADMAP.md](ROADMAP.md) : registre consolidé des livraisons, versions, statuts, temps et validations. Cinq modèles (01 v2, 02–05 v1) et cinq supports formateur HTML livrés localement. Modèle 01 approuvé explicitement ; les demandes de poursuivre pour 02–04 autorisent la construction des supports. Aucun TP Docker/NFS/HAProxy/Compose réel ni dimensionnement validé ; URL publiques non confirmées.
- [SECTION_01](docs/pedagogy/SECTION_01.md) clôturée ; Nginx transféré à [SECTION_02](docs/pedagogy/SECTION_02.md), après installation. Pas de TP Linux autonome ; future ressource Linux facultative.
- [SECTION_03](docs/pedagogy/SECTION_03.md) : images, cache, registre local isolé et variante registre privé distant TLS/authentifié à confirmer, multi-stage.
- [SECTION_04](docs/pedagogy/SECTION_04.md) : stockage et NFSv4, serveur préparé en PREP ; deux hôtes Docker, UID/GID et isolation à confirmer.
- [SECTION_05](docs/pedagogy/SECTION_05.md) : support formateur livré pour relecture, 28 écrans, 25 captures, 82 min indicatives, marge 10–15. Contrôles Chromium réussis, aucune erreur JS relevée. TP HAProxy réel non exécuté. Conserver ~/docker-model04/{a/index.html,b/index.html,haproxy.cfg} pour Compose.
- [PROJECT_RULES](PROJECT_RULES.md) : simulateurs autonomes sans terminal émulé, supports formateur autonomes, explications pendant pratique, PREP/CLASS distincts, mise à jour immédiate des documents après chaque livraison.
- [SUPPORT_PARTICIPANT](docs/pedagogy/SUPPORT_PARTICIPANT.md) : futur PDF autonome et liens vers modèles publiés ; rédaction non commencée. Pas de publication des HTML formateur dans le dépôt public.

- [SECTION_06](docs/pedagogy/SECTION_06.md) : modèle 05 v1 livré, quatre contextes, 23 phases, 74 assertions et Chromium réussis, deux YAML analysés statiquement. Reprise des fichiers HAProxy du modèle 04, services net04-a/b, proxy, projet compose05 et volume distinct compose05-data. Introduction Swarm/Kubernetes/OpenShift incluse. Support formateur à concevoir sur instruction ; aucun test réel.

## NEXT
Attendre validation/relecture du modèle 05 et demande explicite avant section 06 du support formateur HTML. Réutiliser les fichiers du modèle 05 et distinguer PREP/CLASS, prévoir la comparaison d'orchestration sans TP cluster. Tester en PREP les sections 02–06 sur VM isolées, notamment registre privé, NFS, réseau, HAProxy et Compose ; versions, digests, ports, preuves, durées et ressources à relever. URL publiques, recette site et vidéoprojecteur, PDF participant non confirmés ou à produire. Mettre à jour immédiatement ROADMAP, HANDOFF et les fiches concernées à chaque livraison. Ne pas anticiper modèle 06 Ansible.
