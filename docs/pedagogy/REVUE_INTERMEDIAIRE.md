# Revue intermédiaire — Docker & Ansible Ambient IT
15/12/2026 — audit documentaire et statique du 15/12, avant recette réelle ; sections 1–2 photographie historique. Sections 3–5 critères de travail, suivi actif ci-dessous. Autorité [PROJECT_RULES](../../PROJECT_RULES.md), [VM_SUPPORT](../architecture/VM_SUPPORT.md). Cette revue n'est ni une recette, ni un conducteur oral, ni une promotion SORIA.

## 1. Sources exactes et état lors de l'audit (historique)
- Annexe originale « Formation Docker & Ansible : Container DevOps », mise à jour 11/11/2026, 6 pages, relue intégralement depuis le fichier privé Annexe-1-Fiche-descriptive-docker (5).pdf. Le présent document synthétise sans republier l'annexe. [CATALOGUE](../requirements/CATALOGUE.md) est une synthèse, pas un substitut à l'original. Les thèmes détaillés absents de la synthèse ont été pris en compte.
- SORIA dev 3f6d5a6389f86389df0edfb6469cd80ec0ef6b17, Jenkins #399 success ; Actions 49553646791/49553646812/49553646864 success. Main SORIA 8488dd703dad1b1055c9ea0fb24c3a8fa00008a9 gelé. Les 16 sources MDX et Introduction IaC V3 ont été rouvertes sur dev ; contrôle des sections, métadonnées, commandes et dépendances, 268 blocs de code encodés JSON décodés (hors autres blocs littéraux), 25 liens vers simulateurs dont lien Kubernetes facultatif. Vérification des neuf sources épinglées du lab SSH au commit 46b4d7f59b5e4f83aaeb162676e48732dbabf48f : les fichiers existent dans le dépôt. Le navigateur/CI a déjà ses preuves au SHA ; pas de nouvelle inspection visuelle directe ni test VM, pas de test de syntaxe Ansible, pas de validation des temps.
- [Journal mono-VM](../architecture/MONO_VM_VALIDATION.md) et [HANDOFF](../../HANDOFF.md) : preuves antérieures partielles SSH/inventaires/facts/file/HAProxy et NFS ; ne pas assimiler à un parcours intégral à froid. VM actuellement disponible non diagnostiquée.
- Toutes les références D01–D08 désignent l'ordre pédagogique 1–8 (fichiers Docker 00–07) ; A01–A08 désignent les leçons Ansible. Les sources sont celles de https://github.com/ben-edu/soria-academie-web/tree/3f6d5a6389f86389df0edfb6469cd80ec0ef6b17/src/content/lessons/ . Ne pas confondre numéros de cours et checkpoints.

| ID | Source MDX (sous src/content/lessons/) | Minutes web |
|---|---|---:|
| D01 | docker-00-introduction.mdx | 35 |
| D02 | docker-01-installation.mdx | 65 |
| D03 | docker-02-le-conteneur.mdx | 20 |
| D04 | docker-03-images.mdx | 65 |
| D05 | docker-04-stockage.mdx | 95 |
| D06 | docker-05-reseaux.mdx | 90 |
| D07 | docker-06-compose.mdx | 90 |
| D08 | docker-07-production.mdx | 100 |
| A01 | ansible-01-architecture-installation.mdx | 40 |
| A02 | ansible-02-inventaires-ssh-ciblage.mdx | 65 |
| A03 | ansible-03-ad-hoc-modules-facts.mdx | 45 |
| A04 | ansible-04-playbooks-taches-idempotence.mdx | 80 |
| A05 | ansible-05-variables-conditions-boucles-handlers.mdx | 60 |
| A06 | ansible-06-templates-roles.mdx | 50 |
| A07 | ansible-07-vault-gestion-erreurs.mdx | 55 |
| A08 | ansible-08-automatisation-docker.mdx | 110 |

Introduction IaC V3 : src/components/iac/introduction-v3.html, 25 min indicatives. Total web estimé 1090 min = 560 Docker + 505 Ansible + 25 introduction. Ce total n'est pas le temps de classe et ne valide pas 40/60.

## 2. Couverture de l'annexe lors de l'audit (historique)
Statuts : COUVERT = support identifié, non une preuve d'exécution ; À COMPLÉTER = notion ou manipulation à rendre explicite ; À VALIDER = preuve pratique nécessaire. À la date de l'audit, les propositions n'étaient pas encore appliquées au site : voir suivi actif ci-dessous. La sélection détaillée provisoire par leçon est préparée avant son TP dans la V1 privée, puis révisée et consolidée après preuves.

| Exigence de l'annexe | Source et repère | Couverture / suite |
|---|---|---|
| J1 matin : concept, usages, VM vs conteneurs, architecture, atouts/limites, autres gestionnaires | D01 §01–07, D02 §06, D03 §02 | Concept et architecture couverts ; comparaison succincte explicite des atouts/limites et autres gestionnaires à compléter (R01) |
| Installation Docker et Compose, utilisation du Help | D02 §01–03 | Installation couverte ; aide CLI à compléter (R02) ; procédure APT officielle, versions et droits à valider à CP01 |
| Cycle de vie, run interactif/détaché, exec/inspect/logs, arrêt/redémarrage/suppression ; TP serveur web | D02 §04–05, D03 §01–04 | Couvert, CP01 ; vérifier HTTP et identité du conteneur après stop/start/restart |
| Image, Dockerfile, Docker Hub, registre privé, multi-stage ; TP Alpine enrichi + publication | D04 §01–04 | Build Alpine curl, push/pull registre local et multi-stage présents. Rappeler Docker Hub dépôt public/privé, tag/push/pull, sans exiger compte Docker Hub supplémentaire ni publication publique. CP02 à valider. L'annexe ne prescrit ni registre distant ni TLS/authentification ; le registre privé de lab loopback permet le TP isolé si validé, variante distante sécurisée reste complément conditionnel, pas un prérequis obligatoire. Ne pas modifier le registre CloudShop. |
| J1 après-midi : volumes nommés, bind, RO, bonnes pratiques ; créer fichiers via bind et monter NFS | D05 §01–05, variante RW et §04 NFS | Le support D05 refondu comporte la création d'un fichier neuf depuis le conteneur RW et le constat hôte (R03), ainsi qu'un contrôle NFS et une référence PREP séparés (R08). D05 déclaré terminé et testé le 17/12 ; preuves détaillées CP03 et PREP complète à froid non transmises. |
| Réseaux/drivers dont bridge, host, overlay ; création/raccordement ; TP HAProxy + deux backends | D06 §01–04 | Bridge, host, none, DNS et ports couverts. Overlay absent du texte des leçons : ajout conceptuel (R04), sans imposer cluster. HAProxy HTTP, arrêt/reprise à CP04. |
| J2 matin : Compose installation, YAML, multi-conteneurs, volumes/réseaux ; reprendre HAProxy | D02 §02–03, D07 §01–03 | Couvert. Compose réutilise ~/docker-model04/a, b, haproxy.cfg ; CP04 doit les conserver et libérer 8083, CP05 doit laisser les fichiers. |
| Orchestration, outils, avantages ; Swarm/Kubernetes/OpenShift | D07 §04 | Couvert au niveau introduction, pas de TP cluster exigé. |
| J2 après-midi : Ansible, déclaratif/impératif, architecture, fonctionnement, avantages/inconvénients, installation et configuration | Introduction IaC V3, A01 §01–05 | Couvert dans l'ensemble ; expliciter avantages/limites d'Ansible avec exemples (R05). Pipx et ping local à CP06. |
| Inventaires avancés, ciblage, inventaire par défaut ; TP sur cibles fournies | A02 §01–06 | INI/YAML, groupes, motifs, limit, SSH présents. Inventaire par défaut non expliqué : ajout (R06). Cibles logiques du profil mono-VM à vérifier ; pas d'affirmation de trois VM indépendantes. CP07. |
| J3 matin : ad hoc vs playbook, plays/tâches, playbooks avancés, installer HAProxy | A03 §01–02, A04 §01–06, A05/A06 | Couvert. HAProxy et deux Nginx installés par modules, idempotence, variables/conditions/boucles/handlers et rôles ; CP08/09. |
| Facts et relevé configuration HAProxy/WEBs | A03 §03 et A04–06 | Couvert (distribution, version, Python, service manager, hostname), relevé des trois cibles à CP07/08. |
| J3 après-midi : Vault, fichier de mot de passe, TP mot de passe administrateur de la machine HAProxy | A07 §01–03 | Chiffrement, vars_files, no_log, mot de passe Vault correct/incorrect présents. Le secret est générique et fichier mot de passe seulement évoqué : compléter R07. Utiliser un mot de passe fictif représentant l'administrateur du proxy ; ne pas modifier la politique SSH/sudo ni exiger un vrai secret. |
| Blocs et gestion d'erreurs | A07 §04–06 | Couvert, block/rescue/always, FAILED vs UNREACHABLE, récupération répertoire sans toucher au service, CP10. |
| Module Docker ; créer images et conteneurs ; cycle de vie, TP gérer images/conteneurs | A08 §01–08 | API, collection, pull, démarrage, suppression/recréation, bridge, HTTP, rejeu, nettoyage présents. Création d'image par build absente, à compléter R09 ; ajouter une observation arrêt/redémarrage ciblés si nécessaire pour rendre le cycle de vie explicite. CP11. |
| QCM final, support numérique, 21 h, 60% pratique/40% théorie | Site, ROADMAP, contrat oral | Support conçu ; QCM final et minutage à finaliser après preuves. Pré-positionnement/compte GitHub/accès réseau à vérifier selon organisation habituelle du centre, pas de nouvelle formalité imposée. |

## 3. Corrections et points de vigilance à traiter avant le checkpoint concerné
Les R01–R09 sont issus de la comparaison avec l'annexe et/ou d'une condition indispensable au TP. Les T01–T08 sont des risques ou contrôles de recette, pas des échecs constatés en VM. Ne pas attendre la fin de la recette pour corriger un défaut rencontré ; aucun changement SORIA pendant l'audit initial. Réviser chaque page concernée avant son passage manuel, avec contrôle de publication et non-régression. Maintenir les compléments web.

| ID / échéance | Constat / action |
|---|---|
| R01 / CP01 | D01 : quelques phrases sur cas d'usage, avantages/limites et autres gestionnaires (ex. Podman/LXC, distinction des niveaux). Pas de TP supplémentaire. |
| R02 / CP01 | D02 : démonstration courte de docker --help et docker run --help ; comprendre syntaxe et option, pas apprendre une liste. |
| R03 / CP03 | D05 §C : les deux écritures (index.html et note-conteneur.txt neuf) et les contrôles hôte ls -ln, cat, curl sont intégrés le 17/12 ; adapter UID/GID réellement observés, préserver le test RO. Tests D05 déclarés effectués le 17/12 ; preuve détaillée R03 non transmise. |
| R04 / CP04 | D06 §01 : expliquer overlay pour réseau multi-hôte, distinguer bridge sur un moteur ; aucune création de Swarm nécessaire. |
| R05 / CP06 | A01 : faire apparaître explicitement les bénéfices et limites : agentless, réutilisabilité/idempotence selon tâches, accès et dépendances, pas de boucle permanente, erreurs partielles. IaC V3 couvre déclaratif/impératif, pas de répétition longue. |
| R06 / CP07 | A02 : expliquer inventaire par défaut, configuration locale du lab et option -i ; exemple court d'utilisation sans -i via ansible.cfg du lab. Ne pas éditer /etc/ansible/hosts global. Conserver INI/YAML et contrôle de cible. |
| R07 / CP10 | A07 : nommer la variable de mot de passe fictif de l'administrateur proxy ; montrer un fichier de mot de passe Vault local privé (permissions restrictives, éditeur sans commande contenant le secret) et --vault-password-file ; vérifier absence de divulgation, ne pas versionner/cloner. Garder la distinction entre secret stocké et mot de passe Vault. Démonstration interactive existante conservée. |
| R08 / CP03 | NFS : contrôle préalable et référence PREP formateur séparés intégrés le 17/12, avec configuration loopback NFSv4.2, export, drop-in et contraintes. Pas de procédure PREP complète testée. Reprendre le journal de recette, établir la procédure exacte serveur/export/UID/écoutes et tester sur CP00→CP03. Le formateur prépare/répare via VM Support si nécessaire ; le participant réalise le montage et les preuves. Ne pas précharger Docker/Ansible dans CP00. |
| R09 / CP11 | A08 : intégrer une construction d'image réelle par module community.docker (candidat docker_image_build, vérifier contrat/version et Buildx lors de recette), de préférence petite image Nginx personnalisée utilisée dans le TP final ou réutiliser un contexte Alpine du cours. Conserver HAProxy + deux backends, pull, bridge, volumes, HTTP et rejeu. Prouver image créée, conteneur utilisant l'image, cycle de vie et pas de rebuild/recreate inutile. Fixer la variante exacte avec le formateur lors de cette étape ; pas d'ajout de leçon autonome. |
| T01 / CP00–01 | VM réelle et accès : OS, CPU/RAM/disque, UID/GID, SSH, sudo, Internet/dépôts, Guacamole, contexte Docker éventuellement présent et ressources CloudShop. La VM de référence historique n'est pas la VM actuelle. Ne pas désinstaller aveuglément. Vérifier version catalogue 29.9.3 vs version réellement disponible, documenter écart ; ne pas déclarer une version stable actuelle sans preuve. |
| T02 / CP02 | Registre 5000 : collision, pull/push/tag, suppression uniquement des tags du TP et récupération vérifiée. Registre loopback non authentifié isolé ; TLS/auth distante non prouvés et seulement si profil fourni/nécessaire. Tags évolutifs : relever versions/digests ; conserver images nécessaires. |
| T03 / CP04–05 | 8083 utilisé par CLI puis Compose, 8084 variante Compose ; vérifier nettoyage du conteneur/réseau CLI avant Compose, fichiers conservés, puis down et preuve persistance volume. D08 (8085) complément web, non prérequis A01 ; tester le contenu séparément s'il est retenu, jamais au détriment TP requis. |
| T04 / CP06–07 | Pipx ensurepath (nouveau shell), Python et accès aux dépôts. Neuf fichiers épinglés accessibles via GitHub ; tester téléchargement/build réel, génération des clés et known_hosts. A02 contient longue boucle de téléchargement et de vérification des empreintes : simplifier par étapes courtes ou procédure réutilisable expliquée, sans désactiver la confiance SSH. Les protections indispensables ne deviennent pas un exercice shell avancé. Le kit SUPPORT ne remplace pas le ciblage/SSH à réaliser par l'apprenant. |
| T05 / CP08–09 | A04 garde de profil et démarrage par /proc ; A05 rechargement PID -sf, A06 rôle reprenant contrôles/handlers : vérifier sur cible conteneur réelle, PID et arguments, validation fichier, header, deux backends, rejeu. Procédure de secours si fichier modifié mais handler échoué (un rejeu identique peut ne pas notifier) à tester. Simplifier la mécanique répétée sans affaiblir les contrôles ni masquer le changement ; ne pas rejouer A04/A05 après évolution. Variante systemd non testée, non nécessaire au profil référence ; marquer explicitement ses limites. |
| T06 / CP10–11 | A07 exécute umask 077 dans le shell ; A08 crée a/b et index.html sans mode explicite. Dans le même terminal, droits 0700/0600 possibles, Nginx non-root peut ne pas lire les fichiers montés. Isoler la création privée Vault dans un sous-shell ou rétablir umask initial ; expliciter droits de lecture du seul contenu public du TP (pas chmod global ni modification de secrets). Vérifier cas même terminal et nouveau terminal. Risque source, pas panne observée. |
| T07 / CP11 | API locale rootful : pipx inject requests, collection candidate 5.4.1, interpréteur ansible_playbook_python, become local ; vérifier droits et dépendances, module_defaults, docker_host_info, image build/pull, network et container. Contrôler préflight labels et collisions, absence de faux succès HTTP, DNS dynamique après recréation, réponse A/B, IDs et changed au rejeu. Nettoyage uniquement noms réservés. Aucun accès à moteur distant. |
| T08 / tous | Audit de simplicité : commandes répétées avec contexte, -i, variables d'environnement, arguments, longues boucles et shell ; retirer seulement ce qui est inutile après test. Préserver les contrôles d'identité, périmètre et preuves. Métadonnées next A01–A07 portent encore « à venir » ; la navigation utilise nextLesson réelle (layout), actualiser ces métadonnées au passage si nécessaire, vérifier la navigation en staging sans changement global. |

## 4. Continuité et ordre de classe
Le fil rouge est cohérent : installation → cycle de vie/images/registre → données/NFS → réseaux/HAProxy CLI → Compose → IaC/Ansible natif → cibles Linux SSH/Python → facts → configuration HAProxy/Nginx → évolutions vars/handlers/roles → Vault/blocs → gestion des objets Docker par API. Ne pas confondre les TP SSH (28083) et Docker API (28084). A08 est un nouvel inventaire localhost dans ~/ansible-soria-docker, distinct de ~/ansible-soria-lab. Le NFS et les cibles n'ont pas besoin de rester en service si leur exercice est terminé, sauf continuité explicitée par le cours ; conserver fichiers nécessaires. D08 production n'est pas un préalable. Les autres profils restent documentés et non supposés testés.

Durées web : J1 matin D01–04 185 min / 210 ; J1 après-midi D05–06 185 / 210 ; J2 matin D07 90 / 210 (D08 100 min en complément, à sélectionner seulement si compatible, sinon autonomie ; temps disponible pour consolidation/exercices). J2 après-midi IaC/A01/A02 130 / 210 (80 min préparation/diagnostic/marge). J3 matin A03–06 complets 235 / 210 : dépassement théorique de 25 min avant marge. Proposition déjà consignée : 45+80+45+25=195 et marge 15, à mesurer ; sélectionner les sous-sections nécessaires, pas diminuer le web. J3 après-midi A07/A08 165 + QCM 25 + marge 20 = 210 avant ajustement suite R07/R09. La cible 504 min théorie et 756 min pratique sur 1260 min reste non démontrée ; mesurer par séquence, inclure attente, interventions et marges distinctement. V1 privée par leçon en parallèle de la recette, non finalisée avant preuves. Ne pas avancer de durée définitive.

## 5. Plan de recette et preuves (ordre CP00–CP11)
Voir [VM Support](../architecture/VM_SUPPORT.md). Ces critères sont attendus, non PASS. À chaque checkpoint relever source SHA, versions/digests, état de départ, sortie réelle, temps théorie/manipulation/attente/diagnostic, écart, correction et rejeu ; conserver preuves privées sans secrets. Statuts PENDING/PASS/FAIL/BLOCKED/NOT_APPLICABLE motivé ; un TP obligatoire ne peut être écarté par NOT_APPLICABLE sans décision/alternative. Un outil de réparation n'est pas une preuve d'apprentissage manuel.

| CP | Séquence | Critère de passage / état à conserver |
|---|---|---|
| CP00 | Diagnostic et préparation formateur | Ubuntu GUI propre, accès/ressources, Internet, outils de base, Docker/Compose/Ansible absents, aucun objet TP ; préflight lecture seule avant décision. Protéger CloudShop et état historique, copie kit seule possible. Tester l'accès formateur avec Pascal selon méthode habituelle ; sauvegarder snapshot sain si disponible. |
| CP01 | D01–D03 | Installation manuelle moteur et plugin Compose, client/serveur, hello-world, help CLI, HTTP Nginx 8080, inspect/logs/stop/start/restart et suppression ciblée ; Alpine A/B isolation, PID1 et couche. Conserver images utiles, aucun conteneur de démo actif requis. |
| CP02 | D04 | Image Alpine enrichie exécutable, registre loopback 5000, tag/push/list/pull après retrait des tags, image exécutée ; multi-stage et preuve taille/artefact. Retirer registre de lab selon procédure, préserver autres registres. Conserver contextes Dockerfile et images utiles. |
| CP03 | D05 | Persistance couche/volume, RO refusé, bind RW création fichier depuis conteneur, lecture hôte ; NFSv4 montage, partage, RO/root_squash, lecture après recréation. PREP NFS validée séparément ; volumes TP nettoyés selon cours, export/données conservés tant que nécessaires, pas d'arrêt avec mounts hard actifs. |
| CP04 | D06 | Bridge, DNS et isolation, raccordement, port interne vs publié ; HAProxy config validée, HTTP A/B 8083, retrait et retour des backends, nettoyage conteneurs/réseau CLI. Conserver ~/docker-model04/a,b,haproxy.cfg pour Compose. |
| CP05 | D07 | compose config/up/ps, HTTP A/B 8083, stop/start IDs, changement 8084, down, volume nommé persistant et retrait ciblé ; introduction orchestration. Conserver fichiers/images, libérer ports. D08 complément isolé selon besoin, sans obligation de TP pour catalogue. |
| CP06 | IaC/A01 | Installation pipx/ansible-core manuelle, PATH, versions et Python, ansible-doc et ping localhost. Aucun Terraform. |
| CP07 | A02/A03 | Préparer dossier et 3 cibles proxy/web1/web2 distinctes via Docker/SSH, empreintes vérifiées, INI/YAML mêmes groupes, inventaire par défaut et ciblage, ping distant et facts des trois, résultat FAILED non destructif et correction. Conserver cibles, .state et inventaires privés, ports 22211–22213/28083. |
| CP08 | A04 | demo.yml création, stat/check/diff/rejeu et dérive contrôlée ; Nginx et HAProxy installés par playbook, HTTP deux identités 28083, second passage sans modification inutile. Conserver fichiers/cibles et preuve ; arrêt si erreur. |
| CP09 | A05/A06 | Variables, when, loop, register, modification de configuration avec handler, header variables-v2, puis rôle/template roles-v3 et preuve HTTP des deux backends. Rejeu sans reload inutile, secours contrôlé si échec, conserver état courant ; ne pas rejouer anciennes versions. |
| CP10 | A07 | Secret fictif admin proxy chiffré, accès correct/incorrect, fichier mot de passe privé, no_log sans fuite ; recovery.yml deux chemins, rescued=1 puis rescued=0 attendu, aucun service modifié. Préserver secrets locaux hors preuves et ne pas propager umask restrictive à CP11. |
| CP11 | A08 | Docker API locale, collection/dépendances vérifiées, image créée par module et pull, bridge/3 conteneurs dédiés, HTTP A/B 28084, rejeu IDs/changed, arrêt/reprise et suppression/recréation A avec DNS dynamique, HTTP après récupération, nettoyage 4 objets seuls et images utiles conservées ; préserver cibles SSH/CloudShop/autres TP. |

Après CP11 : corriger et retester écarts, vérifier kit support séparément, sauvegarder preuves, retour CP00 avec kit validé, contrôle clone selon Pascal. Consolider couverture/temps/QCM et conducteur privé final ; V1 testées pendant recette.

## Suivi actif au 16/12/2026

| Correctifs | État / preuve |
|---|---|
| R01, R02 | Intégrés SORIA dev b3192e518d775cc739ce9dda3cec9cad5cc244f6 ; Jenkins et deux Actions success, relecture exacte/diff vérifiés. D02 réussite rapportée, pas de sortie/timing complet. |
| R03, R08 | Intégration pédagogique R03/R08 publiée sur staging (PR #99, Jenkins #408, SHA exact contrôlé) ; D05 déclaré terminé et testé le 17/12 ; preuves détaillées R03/CP03 non transmises, PREP R08 à compléter/vérifier séparément comme outil formateur. |
| R04 | Ouvert, avant CP04. |
| R05, R06 | Ouverts, avant CP06/CP07 respectivement. |
| R07, R09 | Ouverts, avant CP10/CP11 respectivement. |
| T01 | Diagnostic A/B rapporté, préparation A avec réserves de preuve (voir kit). |
| T02 | Révisions web antérieures non validées pédagogiquement, aperçu V3 non validé, Design Kit Google livré puis refonte directe transitoire. Export Google reçu et fond/forme approuvés par le formateur (PED-010) : nouveau gabarit apprenant, intégration D04 68c1f809 (PR #98, staging #407, contrôles techniques réussis ; conformité du rendu publié au modèle Google confirmée par le formateur). Le 16/12, formateur confirme réussite des manipulations et commandes D04 ; validation pratique rapportée, détails T02/CP02 (sorties, versions, durée, étapes distinctes) non reçus, aucun PASS intégral documenté. Conducteur V1 privé non révisé ; passage D05 autorisé (PED-011). |
| T03–T07 | Contrôles à effectuer aux CP concernés, pas de FAIL/PASS anticipé. |
| T08 | À vérifier en continu, simplification sans affaiblissement des protections ni preuves. |

L'état courant et la prochaine action sont dans [HANDOFF](../../HANDOFF.md). Les observations et preuves datées sont dans le [journal](../governance/RECETTE_LOG.md). Couverture majoritaire, recette réelle et conformité finale ouvertes. Correctif IaC différé selon [IAC_ROADMAP](IAC_ROADMAP.md), sans bloquer la recette et sur instruction. Maintenir main SORIA gelé.

[Version complète précédente](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/2dbf526ca1a9990e68d5244658438d4b9379c705/docs/pedagogy/REVUE_INTERMEDIAIRE.md) : audit et retours historiques, points de reprise périmés non prescriptifs.
