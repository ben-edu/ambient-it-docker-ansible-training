# Roadmap — Docker & Ansible

État consolidé au 13/12/2026. Référentiel : [catalogue](docs/requirements/CATALOGUE.md), 21 h / 3 jours, 40 % théorie et 60 % pratique à vérifier lors des essais.

## Registre des livrables et des jalons

| Jour | Section formateur | Modèle | État du modèle | État du support HTML formateur | TP réel | Durée cible |
|---|---|---|---|---|---|---|
| J1 | [01 — Pourquoi Docker ?](docs/pedagogy/SECTION_01.md) | — | — | Livré ; conception clôturée | Sans TP autonome | 20–25 min |
| J1 | [02 — Installation et premier conteneur](docs/pedagogy/SECTION_02.md) | 01 v2 | Livré, approuvé explicitement | v2 guidage précis livrée pour relecture | À tester | 55–65 min |
| J1 | [03 — Images, Dockerfile, Registry, Multi-stage](docs/pedagogy/SECTION_03.md) | 02 v1 | Livré ; poursuite demandée | v2 guidage précis livrée pour relecture | À tester | 75–85 min |
| J1 | [04 — Persistance, volumes, bind, NFS](docs/pedagogy/SECTION_04.md) | 03 v1 | Livré ; poursuite demandée | v2 guidage précis livrée pour relecture | À tester | 80–90 min |
| J1 | [05 — Networking & HAProxy](docs/pedagogy/SECTION_05.md) | 04 v1 | Livré ; poursuite demandée | v2 guidage précis livrée pour relecture | À tester | 85–95 min |
| J2 | [06 — Docker Compose et orchestration](docs/pedagogy/SECTION_06.md) | 05 v1 | Livré ; poursuite demandée | v2 guidage précis livrée pour relecture | À tester | 85–95 min |
| J2 | [07 — Architecture Ansible et inventaires](docs/pedagogy/SECTION_07.md) | 06 v1 | Livré ; adaptation infrastructure requise | Livré ; adaptation requise | À tester | 95–115 min |
| J3 | 08 — Playbooks, Tasks et Facts | 07 | À concevoir | À concevoir | À tester | À estimer |
| J3 | 09 — Vault et gestion des erreurs | 08 | À concevoir | À concevoir | À tester | À estimer |
| J3 | 10 — Automatisation Docker avec Ansible | 09 | À concevoir | À concevoir | À tester | À estimer |

Numéros des sections 06–10 prévisionnels. La demande de poursuivre autorise la conception suivante sans impliquer une validation technique ou une approbation explicite de tous les livrables. 6/9 modèles livrés ; 7/10 sections formateur prévisionnelles livrées. Cela ne représente pas un pourcentage d'achèvement des 21 h.

## Inventaire des fichiers livrés localement (non publiés dans le dépôt public)
| Modèle | HTML + archive source (suffixe _Sources.zip) | Support HTML formateur | Tests de simulation documentés |
|---|---|---|---|
| — | — | Docker_Ansible_Section_01_Formateur.html | Navigation Chromium |
| 01 | SORIA_Docker_Modele_01_v2.html | Docker_Ansible_Section_02_Formateur_v2.html (remplace v1 pour relecture) | État + Chromium ; 3 contextes, 13 opérations C |
| 02 | SORIA_Docker_Modele_02_v1.html | Docker_Ansible_Section_03_Formateur_v2.html (remplace v1 pour relecture) | 16 assertions, 25 phases |
| 03 | SORIA_Docker_Modele_03_v1.html | Docker_Ansible_Section_04_Formateur_v2.html (remplace v1 pour relecture) | 64 assertions, 26 phases |
| 04 | SORIA_Docker_Modele_04_v1.html | Docker_Ansible_Section_05_Formateur_v2.html (remplace v1 pour relecture) | 58 assertions, 25 phases |
| 05 | SORIA_Docker_Modele_05_v1.html | Docker_Ansible_Section_06_Formateur_v2.html (remplace v1 pour relecture) | 74 assertions, 23 phases ; analyse YAML statique |
| 06 | SORIA_Ansible_Modele_06_v1.html | Docker_Ansible_Section_07_Formateur.html | 71 assertions, 23 phases ; analyse YAML statique |

Les noms ci-dessus sont un inventaire, pas des liens de téléchargement. Les URL publiques SORIA Académie des six modèles ne sont pas confirmées. Les HTML formateur et ZIP livrés dans la conversation ne sont pas archivés dans ce dépôt public.

## Budget J1
Sections 01–05 : 315–360 min (5 h 15–6 h) hors marges ; marge cumulée 35–55 min (section 02 : 5–10, sections 03–05 : 10–15 chacune), soit 350–415 min (5 h 50–6 h 55). Variante registre distant : 5–10 min supplémentaires ; total avec marges et variante 355–425 min (5 h 55–7 h 05). Préserver les TP obligatoires, limiter les compléments facultatifs et mesurer les temps pour respecter les 7 h. Temps de parole/pratique à mesurer ; ne pas assimiler ces estimations à un minutage réel.

## Budget J2 (provisoire)
Section 06 : 85–95 min hors marge, 95–110 min avec marge ; section 07 : 95–115 min hors marge, 105–130 min avec marge ; total des sections 06–07 : 180–210 min hors marges, 200–240 min avec marges. Temps non mesurés ; répartition du reste de J2 à préciser lors des essais.

## Jalons transversaux
- [Support participant PDF](docs/pedagogy/SUPPORT_PARTICIPANT.md) : structure définie, rédaction non commencée ; liens contextuels vers les URL vérifiées.
- Couverture catalogue à maintenir : registre privé réellement accessible, NFS, réseau bridge HAProxy ; Compose et introduction Swarm/Kubernetes/OpenShift en J2 ; installation Ansible, ad hoc, facts, Vault, blocs, automatisation Docker, QCM final. Les points futurs ne sont pas validés.
- PREP : versions/digests, topologie, isolation, droits et ressources des VM ; registre privé TLS/authentifié et NFS dédié ; tests réels de toutes les sections. Aucune preuve de lab réel ni dimensionnement validé.
- Recette site, vidéoprojecteur et liens publics : à confirmer. Livraison, approbation pédagogique, publication et test réel sont quatre états distincts.
- Prochaine action autorisée : voir [HANDOFF](HANDOFF.md). À chaque livraison, mettre à jour la fiche section, ce tableau, le handoff et les repères participant concernés ; après test réel, consigner preuves et limites.

## Révision des conducteurs formateur
Section 01 théorique : version personnelle du formateur conservée. Section 02 v2 : 104 instructions précises, livrée pour relecture et testée côté interface contre le modèle 01 v2. Section 03 v2 : 104 instructions, livrée pour relecture ; parcours des 25 phases du modèle 02 v1 et interface du support vérifiés dans Chromium. Section 04 v2 : 106 instructions, livrée pour relecture ; parcours des 26 phases du modèle 03 v1, paramètres RO/RW, erreurs et interface vérifiés dans Chromium. Section 05 v2 : 101 instructions, livrée pour relecture ; parcours des 25 phases du modèle 04 v1 et interface vérifiés dans Chromium. Section 06 v2 : 90 instructions, livrée pour relecture ; parcours des 23 phases du modèle 05 v1 et interface vérifiés dans Chromium. Section 07 : 105 instructions, livrée pour relecture directement avec guidage précis ; 23 phases et interface vérifiées dans Chromium. Sections 08–10 : à concevoir avec cette exigence. Les tests de lab et la publication restent distincts.

## Contrainte infrastructure confirmée
Contrainte confirmée par le formateur le 13/12/2026 : une seule VM Ubuntu GUI par participant. Référence historique Kubernetes (26/11) : 6 vCPU, 16 Go RAM alloués (15 GiB visibles), disque 96 Go ; sudo et SSH observés sur cette ancienne VM. Ubuntu 24.04.5 LTS confirmé par sortie actuelle du formateur. Allocation et capacités de la prochaine session à recontrôler ; ne pas assimiler l'ancienne VM à un clone Docker & Ansible validé. Préserver la VM CloudShop existante. Aucune modification de VM effectuée.
Revoir le modèle 06 et support 07 (cibles SSH internes en conteneurs : proposition à valider), ainsi que le contrat NFS du modèle 03/support 04 ; vérifier registre privé et automatisation Docker. Suspendre les nouveaux modèles Ansible jusqu'à validation de la solution. Les livrables existants restent archivés, pas de validation des TP.

Recette mono-VM : [protocole et statut](docs/architecture/MONO_VM_VALIDATION.md). Prototype Ansible/SSH/HAProxy préparé et contrôlé statiquement, archive locale livrée. Exécution sur VM en attente du préflight ; NFS, registre TLS et automatisation Docker encore à tester. Aucune modification des modèles ni validation réelle.

Préflight partiel observé le 13/12 : VM actuelle 6 CPU, 15 GiB RAM (13 disponibles), 70G disque disponible, Python 3.12.3, client Docker 29.10.2 et Compose v5.8.1 ; moteur local et collisions à vérifier avant recette. Voir MONO_VM_VALIDATION.md. Pas de test réel du prototype.

Sources de la recette mono-VM v1 publiées dans [labs/mono-vm-probe](labs/mono-vm-probe/) (15 fichiers, empreintes vérifiées). Récupération Git plutôt que ZIP ; préflight du kit puis test réel en attente.

Recette réelle mono-VM : SSH, inventaires, ping, facts et file idempotent validés sur la VM de test ; Nginx installé mais HTTP refusé, HAProxy non exécuté. Diagnostic en cours. VM participants propres, Docker/Ansible non installés au départ. Voir MONO_VM_VALIDATION.md.

13/12/2026 — EXECUTED_PASS SSH/Ansible/HAProxy mono-VM : 3 cibles, 0 échec, 12 HTTP alternées, 66,30 MiB conteneurs en instantané. Architecture de la section 07 confirmée sur VM testée ; adaptation modèle 06/support 07 requise. NFS, registre privé et automatisation Docker non testés. Voir MONO_VM_VALIDATION.md.

Rejeu complet de la recette Ansible/HAProxy réussi : changed=0 et failed=0 sur les trois cibles, 12 HTTP alternées, 66,00 MiB conteneurs en instantané. Idempotence du playbook complet sur état convergé validée. Automatisation Docker, NFS et registre privé restent à tester.
