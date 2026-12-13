# Section 07 — Architecture Ansible, installation et inventaires

Statut : modèle 06 v1 livré pour relecture le 13/12/2026 ; support formateur HTML livré pour relecture le 13/12/2026, directement avec guidage précis. Aucun TP Ansible réel exécuté.

## Modèle 06
Fichiers locaux SORIA_Ansible_Modele_06_v1.html et SORIA_Ansible_Modele_06_v1_Sources.zip. Architecture SVG interactive et inspecteur, sans terminal simulé, backend ni accès SSH. 23 phases réparties en quatre contextes :
- A (5) : besoin d'automatisation, contrôleur/cibles, état souhaité, module file, idempotence.
- B (5) : vérifier Python, installer pipx via APT puis ansible-core, vérifier CLI, préparation des cibles.
- C (6) : inventaire, groupes lab/proxies/web, variables, INI/YAML, analyse et ciblage avec --list-hosts, exclusion.
- D (7) : clés SSH, contrôle d'identité hôte, test SSH, transmission ping, Python distant, retours par hôte, diagnostic.

En classe : A1–A3 puis B/C/D, puis A4–A5 pour la démonstration réelle du module file. Les commandes ad hoc sont introduites par ping/file ; développement complet et facts restent dans la section 08. 

## Contrat de lab à valider
- Contrôleur Ubuntu et trois cibles Linux isolées (proxy, web1, web2), topologie proposée pour les futurs playbooks HAProxy, non dimensionnée. Adresses 192.0.2.11–13 et compte stagiaire purement illustratifs, à remplacer. SSH port 22 illustratif ; adapter ansible_port si besoin. PREP côté cibles : comptes autorisés, SSH, Python compatible, réseau isolé, empreintes hôtes vérifiables. CLASS : installation Ansible sur le contrôleur, inventaire et connexion.
- Installer ansible-core via pipx, sans sudo pipx ni pip système ; vérifier matrice Python et fixer version compatible avant formation. Collections supplémentaires à installer plus tard selon besoin. Aucun agent Ansible permanent sur les cibles Linux.
- Clé de lab dédiée ~/.ssh/ansible06_lab ; ne pas écraser une clé existante. Clé privée uniquement sur contrôleur. Vérifier empreinte hôte via canal fiable avant ssh-copy-id/connexion ; aucune désactivation du contrôle d'identité. Utiliser uniquement des comptes et machines autorisés ; sudo distant seulement selon besoin. 
- Les deux inventaires complets sont dans le ZIP ; utiliser YAML pour D et A4/A5 ou adapter explicitement -i. Hôtes proxy/web1/web2 distincts des groupes proxies/web/lab. Le choix de motif exclut les autres hôtes ; --list-hosts ne les contacte pas. Erreur de parsing illustrée par paramètre ; fichiers de référence valides.
- Démonstration file : répertoire /tmp/ansible06-demo dédié au lab et neuf ou conforme, vérifier avant création ; deuxième passage changed=false si aucun écart ; retrait rmdir seulement si vide. Ne pas généraliser l'idempotence à tous les modules.
- Scénarios d'erreur sur web2 : SSH inaccessible, clé refusée, identité hôte non vérifiée, Python absent/incompatible. Retours individuels des autres cibles sélectionnées ; pas de résultats réellement observés.
- Tests effectués : 71 assertions d'état/contenu/graphes, Chromium via set_content sur 23 phases (navigation, sélection nœuds à la souris/connexions au clavier, paramètres, erreurs, animation, zoom, mobile, aucune erreur JS relevée) ; analyse statique YAML PyYAML. Pas de test Ansible réel, pas de publication site ni recette vidéoprojecteur. Les états sont des instantanés pédagogiques indépendants.
- Versions, IP, droits, durée, ressources et preuves à relever en PREP. Support participant PDF non commencé, URL publique du modèle à renseigner après publication vérifiée.

## Références officielles
https://docs.ansible.com/projects/ansible/latest/installation_guide/intro_installation.html
https://docs.ansible.com/projects/ansible/latest/inventory_guide/intro_inventory.html
https://docs.ansible.com/projects/ansible/latest/inventory_guide/connection_details.html
https://docs.ansible.com/projects/ansible/latest/collections/ansible/builtin/file_module.html
https://docs.ansible.com/projects/ansible/latest/collections/ansible/builtin/ping_module.html

## Livraison du support formateur (13/12/2026)
Fichier local Docker_Ansible_Section_07_Formateur.html (4,9 Mo), 26 écrans, 105 instructions APP/VM/VÉRIFIER/PREP et 23 captures du modèle 06 v1. Scripts oraux par action et version continue dépliable ; commandes copiables, notes, mode projection, deux fiches PREP privées. Progression A1–A3, B1–B5, C1–C6, D1–D7, A4–A5, synthèse. Inventaires YAML/INI complets ; remplacer les valeurs documentaires avant exécution. Clé de lab dédiée, empreintes hôtes vérifiées par console, accès initial autorisé ; commandes SSH avec variables saisies pour les trois cibles (exemples compte/port communs, adapter sinon). Test ping réel unique pour les phases D4–D6, diagnostic ciblé si besoin. Stat avant/après file, deuxième passage sans dérive, nettoyage facultatif par rmdir seulement si dossier vide de lab identifié. Ne pas utiliser sudo pour pipx ou Ansible côté contrôleur ; version compatible à fixer en PREP. Pas de modification réelle des VM par le modèle.

| Unité | Durée nominale |
|---|---:|
| 7.1 / A1–A3 — Architecture et état souhaité | 9 min |
| 7.2 / B — Installation | 19 min |
| 7.3 / C — Inventaires et ciblage | 27 min |
| 7.4 / D — SSH et premier contact | 34 min |
| 7.5 / A4–A5 — Application et idempotence | 11 min |
| Synthèse | 3 min |

Total 103 min nominales, cible 95–115 min hors incidents, marge 10–15 min. Temps non mesurés, PREP hors classe.

Contrôles exécutés : test-model.mjs (71 assertions), test-browser.py contre le HTML original (23 phases, paramètres, sélection, erreurs, animation, zoom, mobile). Capture réelle des 23 phases et vérification des libellés, sélection des nœuds. Support testé dans Chromium via set_content : navigation des 26 écrans, 105 instructions, 23 images chargées, volet oral, copie, zoom, projection des visuels et masquage des deux fiches privées, largeur mobile. Correction de la règle CSS de masquage avant recette finale ; aucune erreur JS relevée lors du test final. Aucun Ansible/SSH réel exécuté. Modèle inchangé. Fichier non publié dans le dépôt public ; relecture attendue.

## Révision infrastructure nécessaire — 13/12/2026
Contrainte confirmée par le formateur le 13/12/2026 : une seule VM Ubuntu GUI par participant. Référence historique Kubernetes (26/11) : 6 vCPU, 16 Go RAM alloués (15 GiB visibles), disque 96 Go ; sudo et SSH observés sur cette ancienne VM. Ubuntu 24.04.5 LTS confirmé par sortie actuelle du formateur. Allocation et capacités de la prochaine session à recontrôler ; ne pas assimiler l'ancienne VM à un clone Docker & Ansible validé. Préserver la VM CloudShop existante. Aucune modification de VM effectuée.
La topologie quatre VM est une ancienne proposition, non retenue comme prérequis. Étudier trois conteneurs cibles SSH/Python isolés dans la VM, contrôleur natif, ports loopback distincts, clés uniques générées après clonage, processus HAProxy sans dépendance systemd ; réserver Docker au contrôleur via connexion locale. Tester réellement avant de valider, puis adapter schémas, commandes, inventaires et support. V1 conservée pour référence, ne pas utiliser telle quelle en classe.

Prototype mono-VM de recette préparé : voir [MONO_VM_VALIDATION.md](../architecture/MONO_VM_VALIDATION.md). Tests statiques uniquement, topologie non validée. Les ports 22211–22213, les clés SSH et le playbook de recette sont des choix candidats, à confirmer après exécution réelle. V2 en attente.

Recette réelle partielle du 13/12/2026 : SSH, deux inventaires, ping, facts et idempotence file réussis sur trois conteneurs Ubuntu 24.04 en une VM. Échec HTTP Nginx en section suivante de la recette ; HAProxy non exécuté. Voir MONO_VM_VALIDATION.md. Le formateur réaffirme que les VM participants doivent être propres à l'ouverture du cours : Ubuntu GUI, Docker et Ansible non installés, aucune image ni cible de lab préchargée. Les installations actuelles sont exclusivement une recette sur VM de référence, non un template participant. Préparer les cibles après installation Docker en classe ; conserver l'installation Ansible comme objectif. Utiliser une base propre distincte, vérifier son état avant clonage ; ne pas cloner la VM de test.

## Architecture mono-VM confirmée par recette réelle — 13/12/2026
13/12/2026 — recette corrigée EXECUTED_PASS pour SSH/Ansible/HAProxy mono-VM, marqueur ANSIBLE_SSH_HAPROXY_PROBE_PASS observé. Nginx déjà installé et config valide ; contrôle processus puis démarrage changed sur web1/web2, URI locale ok. HAProxy installé/configuré/démarré changed sur proxy, URI ok. Recap proxy ok=11 changed=3, web1/web2 ok=12 changed=1 chacun, tous unreachable=0 failed=0 skipped=0. HTTP 12 réponses alternées web2/web1, six par backend. Ressources instantanées après recette : RAM hôte 15 GiB dont 13 disponibles, 1,8 GiB utilisés, swap 4 KiB utilisé, racine 95G dont 70G disponibles. Docker stats proxy 43,62 MiB CPU 0,09 %, web1 11,18 MiB CPU 0,03 %, web2 11,50 MiB CPU 0,03 % ; total 66,30 MiB conteneurs, pas pic ni benchmark de charge. Les tests SSH/inventaires/ping/facts/file du premier passage sont déjà observés ; le script corrigé a atteint le marqueur final. Version exacte ansible-core et dépendances à relever depuis .state/python.lock, versions paquets à relever. La correction PID est validée dans ces conditions, pas une supervision générale. Pas de preuve de répétition intégrale à froid ni d'idempotence de tout le playbook. Architecture mono-VM validée pour ce périmètre sur cette VM ; NFS, registre privé, automatisation Docker et capacité de session complète encore ouverts. VM participants propres, Docker/Ansible non installés au départ. Ne pas cloner la VM de test.
Retenir pour la V2 le contrôleur natif et trois conteneurs cibles Ubuntu SSH/Python, groupes lab/proxies/web, ports loopback 22211–22213, compte lab, clés générées individuellement. Distinguer cibles conteneurisées des VM indépendantes, prévoir préparation après installation Docker, conserver installation Ansible en classe. Pas de systemctl dans les cibles. Le modèle et le support ne sont pas encore modifiés.

Rejeu intégral du playbook corrigé observé : changed=0, failed=0, unreachable=0 sur les trois cibles ; 12 HTTP réparties également. Idempotence du playbook en état convergé validée ; pas de test à froid complet ni validation des autres TP. Modèle 06/support 07 à adapter.

Point de reprise 13/12/2026 : ansible-core 2.21.7 et Python 3.12.3 observés dans le venv de recette ; topologie mono-VM et idempotence confirmées. La version pipx pédagogique reste à éprouver sur VM propre. Ne pas confondre recette et TP final. V2 modèle/support non réalisée ; reprise après instruction. Voir HANDOFF.md.

## Livraison modèle 06 V2 — mono-VM
13/12/2026 — modèle Ansible 06 v2 mono-VM livré pour relecture et intégration staging : SORIA_Ansible_Modele_06_v2.html (SHA256 4bb95ed412401b154b6b6f81bdad7640cd3c1f41d102b0acb56d129ef6437e6a), SORIA_Ansible_Modele_06_v2_Sources.zip (SHA256 4f4dc1c2f8ca9c18d7e21e5fe39ed8a70229df29d409436eb0ca412941c00f5a). Sources exactes V1 révisées, CSS/design et quatre contextes/23 phases conservés. Une VM, contrôleur natif et trois conteneurs Ubuntu, loopback ports 22211–22213, compte lab, clés individuelles .state et contrôle strict des identités hôtes via Docker local de confiance. B5 prépare et construit l'image à partir des fichiers publics épinglés au commit b85143a2e9ca0c7f6f79ea38aed980fc065a7716 ; neuf fichiers lab inclus et SHA Git conformes. D1 clé et cibles, D2 known_hosts/ssh_config, D3 SSH, D4 ping. A4/A5 file /home/lab/ansible-probe-demo. Version classe candidate pipx ansible-core==2.21.7 (venv de recette validé, pipx et parcours manuel V2 à froid non testés). VM participants propres, pas de Docker ni Ansible installés avant le cours. 94 assertions réussies, 23 phases Chromium, syntaxe Bash/Sh, YAML et concordance inventaires/Compose/inspecteur vérifiées, aucune erreur JS, intégrité ZIP. Test d'interface additionnel initial corrigé (lecture de SVG par text_content plutôt que inner_text), suite finale réussie. Aucun test réel nouveau, aucune modification VM, aucun déploiement staging/production. Le ZIP contient README d'intégration. Support 07 V1 désormais à réviser, après intégration du modèle V2. Ne pas modifier le site depuis ce projet.
Ordre réel à reprendre dans le futur support : A1–A3, B1–B5, C1–C6, D1–D7, A4–A5. Les libellés de phase sont conservés ; commandes, captures, notes PREP/CLASS et transitions à actualiser. La procédure B5/D1/D2 est manuelle ; les fichiers de recette publics sont réutilisés, pas run.sh ni smoke.yml en classe. Vérifier collisions, ports et Docker local, état initial propre, empreintes et absence de secret ; ne pas relancer les opérations pour rejouer l'animation. Minutage V1 indicatif seulement. Support 07 V2 non encore produit.
