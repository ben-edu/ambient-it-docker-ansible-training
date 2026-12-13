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
| J2 | [07 — Architecture Ansible et inventaires](docs/pedagogy/SECTION_07.md) | 06 v2 | Livré ; intégration staging déléguée, à vérifier | v2 livrée pour relecture | Recette technique SSH/inventaires/file réussie ; TP final à tester | 110–130 min |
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
| 06 | SORIA_Ansible_Modele_06_v2.html (V1 archivée) | Docker_Ansible_Section_07_Formateur_v2.html | V2 : 94 assertions, 23 phases, Bash/Sh, YAML et contrat de lab |

Les noms ci-dessus sont un inventaire, pas des liens de téléchargement. Les URL publiques SORIA Académie des six modèles ne sont pas confirmées. Les HTML formateur et ZIP livrés dans la conversation ne sont pas archivés dans ce dépôt public.

## Budget J1
Sections 01–05 : 315–360 min (5 h 15–6 h) hors marges ; marge cumulée 35–55 min (section 02 : 5–10, sections 03–05 : 10–15 chacune), soit 350–415 min (5 h 50–6 h 55). Variante registre distant : 5–10 min supplémentaires ; total avec marges et variante 355–425 min (5 h 55–7 h 05). Préserver les TP obligatoires, limiter les compléments facultatifs et mesurer les temps pour respecter les 7 h. Temps de parole/pratique à mesurer ; ne pas assimiler ces estimations à un minutage réel.

## Budget J2 (provisoire)
Section 06 : 85–95 min hors marge, 95–110 min avec marge ; section 07 V2 : 110–130 min hors marge, 120–145 min avec marge ; total des sections 06–07 : 195–225 min hors marges, 215–255 min avec marges. Temps non mesurés ; répartition du reste de J2 à préciser lors des essais.

## Jalons transversaux
- [Support participant PDF](docs/pedagogy/SUPPORT_PARTICIPANT.md) : structure définie, rédaction non commencée ; liens contextuels vers les URL vérifiées.
- Couverture catalogue à maintenir : registre privé réellement accessible, NFS, réseau bridge HAProxy ; Compose et introduction Swarm/Kubernetes/OpenShift en J2 ; installation Ansible, ad hoc, facts, Vault, blocs, automatisation Docker, QCM final. Les points futurs ne sont pas validés.
- PREP : versions/digests, topologie, isolation, droits et ressources des VM ; registre privé TLS/authentifié et NFS dédié ; tests réels de toutes les sections. Recette mono-VM SSH/Ansible/HAProxy réussie ; autres TP et dimensionnement en charge non validés.
- Recette site, vidéoprojecteur et liens publics : à confirmer. Livraison, approbation pédagogique, publication et test réel sont quatre états distincts.
- Prochaine action autorisée : voir [HANDOFF](HANDOFF.md). À chaque livraison, mettre à jour la fiche section, ce tableau, le handoff et les repères participant concernés ; après test réel, consigner preuves et limites.

## Révision des conducteurs formateur
Section 01 théorique : version personnelle du formateur conservée. Section 02 v2 : 104 instructions précises, livrée pour relecture et testée côté interface contre le modèle 01 v2. Section 03 v2 : 104 instructions, livrée pour relecture ; parcours des 25 phases du modèle 02 v1 et interface du support vérifiés dans Chromium. Section 04 v2 : 106 instructions, livrée pour relecture ; parcours des 26 phases du modèle 03 v1, paramètres RO/RW, erreurs et interface vérifiés dans Chromium. Section 05 v2 : 101 instructions, livrée pour relecture ; parcours des 25 phases du modèle 04 v1 et interface vérifiés dans Chromium. Section 06 v2 : 90 instructions, livrée pour relecture ; parcours des 23 phases du modèle 05 v1 et interface vérifiés dans Chromium. Section 07 : 105 instructions, livrée pour relecture directement avec guidage précis ; 23 phases et interface vérifiées dans Chromium. Sections 08–10 : à concevoir avec cette exigence. Les tests de lab et la publication restent distincts.

## État technique consolidé — 13/12/2026
- Une VM Ubuntu GUI par participant, propre au départ (Docker/Ansible absents). VM de recette distincte de l'image participante ; autorisation de modification du formateur, conservation des ressources CloudShop.
- Architecture SSH/Ansible/HAProxy mono-VM confirmée par recette réelle : 3 cibles, deux inventaires, facts, file, HAProxy, 12 HTTP alternées, rejeu complet changed=0 / failed=0. 66,00 MiB conteneurs en instantané. Pas de benchmark, ni validation des TP finaux des autres sections.
- Version ansible-core 2.21.7. 13/12/2026 — ansible-galaxy collection list -p .state/collections observé : community.docker 5.4.1 et community.library_inventory_filtering_v1 1.1.5, installées dans .state/collections/ansible_collections. Warning DSA de cryptography non bloquant. La version/installation effective de requests n'est pas attestée par cet extrait ; vérifier avec .venv/bin/python -c 'import requests; print(requests.__version__)'. Aucun module community.docker encore exécuté. Ne pas réinstaller les collections ni recréer les trois cibles déjà convergées.
- Prochain jalon : étape 5.2, recette community.docker locale à préparer. Puis NFS et registre privé. Révisions modèle 06/support 07 et NFS modèle 03/support 04 selon preuves. Modèles 07–09 en attente de reprise de conception.
- Voir [HANDOFF](HANDOFF.md) pour le point exact de reprise et [preuves](docs/architecture/MONO_VM_VALIDATION.md) pour l'historique complet.

## Préparation Docker Ansible et priorité des corrections
13/12/2026 — requests 2.34.2 importé avec succès dans .venv ; ansible-doc -t module -s community.docker.docker_container trouve le module dans .state/collections avec ANSIBLE_COLLECTIONS_PATH explicite. Warning DSA non bloquant. Aucun appel de module à l'API Docker encore exécuté. Le formateur rappelle le périmètre des corrections existantes : modèle 06/support 07 (architecture mono-VM déjà validée) et modèle 03/support 04 (NFS à valider). L'automatisation Docker concerne le futur modèle 09/section 10 ; le registre privé est une validation distincte du catalogue, pas une refonte identifiée. Recommandation : prioriser correction modèle 06/support 07 et validation NFS/modèle 03/support 04 ; différer le test Docker local complet à la conception du modèle 09 si le formateur retient cette priorité. Ordre définitif à confirmer par son instruction. Ne pas réinstaller les dépendances ni recréer les cibles.

## Livraison corrective modèle 06 V2
13/12/2026 — modèle Ansible 06 v2 mono-VM livré pour relecture et intégration staging : SORIA_Ansible_Modele_06_v2.html (SHA256 4bb95ed412401b154b6b6f81bdad7640cd3c1f41d102b0acb56d129ef6437e6a), SORIA_Ansible_Modele_06_v2_Sources.zip (SHA256 4f4dc1c2f8ca9c18d7e21e5fe39ed8a70229df29d409436eb0ca412941c00f5a). Sources exactes V1 révisées, CSS/design et quatre contextes/23 phases conservés. Une VM, contrôleur natif et trois conteneurs Ubuntu, loopback ports 22211–22213, compte lab, clés individuelles .state et contrôle strict des identités hôtes via Docker local de confiance. B5 prépare et construit l'image à partir des fichiers publics épinglés au commit b85143a2e9ca0c7f6f79ea38aed980fc065a7716 ; neuf fichiers lab inclus et SHA Git conformes. D1 clé et cibles, D2 known_hosts/ssh_config, D3 SSH, D4 ping. A4/A5 file /home/lab/ansible-probe-demo. Version classe candidate pipx ansible-core==2.21.7 (venv de recette validé, pipx et parcours manuel V2 à froid non testés). VM participants propres, pas de Docker ni Ansible installés avant le cours. 94 assertions réussies, 23 phases Chromium, syntaxe Bash/Sh, YAML et concordance inventaires/Compose/inspecteur vérifiées, aucune erreur JS, intégrité ZIP. Test d'interface additionnel initial corrigé (lecture de SVG par text_content plutôt que inner_text), suite finale réussie. Aucun test réel nouveau, aucune modification VM, aucun déploiement staging/production. Le ZIP contient README d'intégration. Support 07 V1 désormais à réviser, après intégration du modèle V2. Ne pas modifier le site depuis ce projet.
Ordre confirmé : intégration staging 06 V2, support 07 V2, validation NFS mono-VM, modèle 03 V2, staging 03 V2, support 04 V3, puis reprise des modèles 07–09. Automatisation Docker à tester au modèle 09 ; registre privé à vérifier séparément.

## Livraison corrective support formateur 07 V2
13/12/2026 — support formateur 07 V2 livré pour relecture : Docker_Ansible_Section_07_Formateur_v2.html, SHA256 a2724f368987b3aa9068701dca30e22b91337dc4ec2d4040cf5608938e104f6c. 26 écrans, 116 étapes APP/VM/VÉRIFIER/PREP, 23 nouvelles captures du modèle 06 V2 exact, deux fiches PREP privées. Reprise du gabarit V1, révision des scripts oraux et commandes, conservation du parcours A1–A3/B/C/D/A4–A5. B5 : préflight Docker local et collisions, récupération sources au commit b85143a2e9ca0c7f6f79ea38aed980fc065a7716, construction image après installation Docker ; 7 fichiers complets reproduits et vérifiés. D1 clé et démarrage, D2 contrôle strict clés hôtes via Docker, D3 trois SSH, D4 ping ; A4/A5 stat/file sur /home/lab/ansible-probe-demo. Les 2 inventaires et 7 fichiers sources correspondent aux fichiers exacts du modèle. Tests navigateur : 26 écrans, 23 images, navigation, copie, notes, zoom, PREP masquée en projection, mobile ; aucune erreur JS. Syntaxe Bash des commandes vérifiée. Un ancien encart V1 corrigé pendant contrôle, puis suite finale réussie. Temps nominal 119 min, cible 110–130 min hors incidents et marge 10–15 min, non mesurés. Recette venv SSH/Ansible/HAProxy déjà réussie, parcours manuel pipx à froid non testé. Aucun test réel nouveau, aucune modification VM. Le formateur a confié l'intégration staging V2 au projet SORIA distinct et explicitement autorisé le support sans attendre le résultat de staging. Staging non vérifié ici, aucune URL inventée, aucune modification du site. HTML formateur non publié dans Git public.
Prochain bloc sur instruction : validation NFS mono-VM et correction modèle 03/support 04. L'ordre antérieur exigeant une confirmation staging avant support 07 est remplacé par l'autorisation explicite du formateur.
