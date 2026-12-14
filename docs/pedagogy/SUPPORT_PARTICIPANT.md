# Support participant — structure évolutive

Statut : cadrage de conception provisoire, 12/12/2026. Aucun support final produit. Le format, le découpage final, le canal de diffusion et la répartition précise des contenus seront décidés ultérieurement avec le formateur.

## Finalité
Un document autonome, utilisable pendant les TP puis comme référence après la formation. Il est distinct du script oral détaillé du formateur. Le catalogue Ambient IT demeure le référentiel de couverture.

## Structure proposée
1. Repères du cours : plan, prérequis, environnement de lab, conventions (machine, terminal, utilisateur), modalités de progression.
2. Fiches concepts courtes : notions essentielles, définitions simples, visuels statiques validés réutilisés du support formateur, légendes et limites utiles. Pas de transcription du discours oral.
3. Partie principale : TP et exercices, organisés selon la progression réelle. Pour chaque TP : besoin et objectif, état initial et prérequis, machine/utilisateur/répertoire, étapes dans l'ordre, commandes copiables, interprétation des commandes et options nécessaires, fichiers complets et chemins, explication des éléments de configuration, résultats attendus, vérifications et critères de réussite, diagnostic des erreurs courantes, nettoyage ou point de reprise si nécessaire.
4. Aides de référence proposées : mémentos de commandes essentielles, glossaire court, liens vers la documentation officielle, questions d'auto-évaluation et exercices facultatifs si utiles. Les corrigés confidentiels et notes de secours du formateur restent hors dépôt public.
5. Traçabilité proposée : versions testées, références aux ressources de lab, correspondance avec les sections du cours, distinction résultat attendu/observé, date ou version du support ; aucune donnée privée ni secret.

## Règles d'évolution
- Le formateur a demandé de réutiliser autant que possible les visuels validés, avec des textes courts et utiles. Le cœur du support est la pratique, commandes, TP, configurations et interprétations.
- Les éléments ajoutés ci-dessus constituent des propositions de structure, non un format définitif. Mettre à jour cette structure au fil des validations pédagogiques, sans commencer la rédaction du support participant avant instruction.
- Privilégier des commandes simples, pas de scripts opaques de rattrapage dans le parcours normal. Documenter les prérequis préparés sans masquer une étape pédagogique.
- Les visuels sont statiques et séparés, défilement manuel, sans logo Ambient IT ; associer les scripts formateur à chaque visuel. Ne plus produire de motion design automatique.

## Ressource complémentaire Linux — à produire
À la fin de la partie conteneurisation (1.4), prévoir un lien vers un futur contenu du formateur consacré au noyau Linux, aux namespaces et aux cgroups. Ce contenu est facultatif et hors du parcours obligatoire Docker & Ansible. URL à renseigner après publication réelle ; ne pas inventer de lien et ne pas annoncer une ressource disponible avant sa création. Conserver dans le support participant un résumé des deux mécanismes et le visuel validé.

## Application web pédagogique — décision du 12/12/2026
Prototyper avec Google AI Studio Build un support participant interactif et autonome, hébergeable sur le site du formateur. Navigation par modules/étapes, schéma dynamique contrôlé manuellement, panneau contextuel (besoin, commande, interprétation, configuration, résultat attendu, vérification, dépannage), copie des commandes, simulation explicitement séparée du TP réel. Premier module : installation native Docker Engine sous Ubuntu, vérification, Nginx après installation et architecture contextualisée. Prévoir extension progressive au catalogue ; pas de script oral formateur dans l'app. Le format final et les contenus techniques seront validés au fur et à mesure. Source de vérité : dépôt spécialisé ; export de code versionnable, pas de secrets, pas de commande distante ni de socket Docker exposé.

## Articulation documentaire et application web
Le support participant PDF ou HTML reste une ressource distincte et autonome, avec notions, TP, commandes et configurations. L'application interactive est intégrée au site du formateur et accessible par des liens contextuels depuis le support, idéalement vers les étapes précises. Ne pas remplacer le document par l'application. URL et format final à définir après réalisation et validation.

## Nouvelle architecture des simulateurs — 12/12/2026
Le support participant PDF autonome est maintenu. Il renverra, aux endroits pertinents, vers les simulateurs indépendants publiés dans la collection Simulateurs de SORIA Académie. Les URL restent à renseigner après publication vérifiée. Le présent projet construit les simulateurs et les supports formateur correspondants ; le projet de développement du site intègre les simulateurs après transmission. Le PDF sera conçu ultérieurement sur instruction du formateur.

| Modèle | Sujet | Jour | URL / statut |
|---|---|---|---|
| 01 | Installation, architecture Docker & premier conteneur | J1 | Modèle v2 approuvé ; URL publique à renseigner |
| 02 | Images, Dockerfile, Registry & Multi-stage build | J1 | v1 livré ; URL à renseigner |
| 03 | Volumes, Bind mounts & NFS | J1 | v2 mono-VM livrée pour staging ; URL à vérifier |
| 04 | Docker Networking & HAProxy | J1 | v1 livré ; URL à renseigner |
| 05 | Docker Compose et introduction à l'orchestration | J2 | v1 livré ; URL à renseigner |
| 06 | Architecture Ansible & Inventaires | J2 | v2 mono-VM livrée pour staging ; URL à vérifier |
| 07 | Playbooks, Tasks & Facts | J3 | À renseigner |
| 08 | Ansible Vault & gestion des erreurs | J3 | À renseigner |
| 09 | Automatisation Docker avec Ansible | J3 | À renseigner |

Découpage proposé par le formateur, évolutif. Vérifier la couverture complète du catalogue au fil de la conception, notamment orchestration, installation Ansible, ad hoc, inspection/redémarrage des conteneurs et évaluation. Chaque simulateur a son propre moteur de simulation, adresse, tests et publication ; mutualiser design, composants graphiques, inspecteur et système d'animation ; aucun terminal simulé. Simulation distincte des opérations réelles. Le PDF conserve les commandes, configurations et résultats attendus même sans accès au site.

Le modèle 01 v2 est un modèle architectural interactif sans terminal émulé. Les commandes et la configuration restent contextuelles ; les manipulations sont faites dans Ubuntu. Le futur PDF devra reprendre le parcours réel du support formateur section 02, avec lien public vérifié et sans dépendre de l'accès au modèle. Aucun PDF commencé.

## Repères section 03 / modèle 02
Support formateur HTML v2 livré pour relecture le 13/12/2026 ; conducteur synchronisé avec les 25 phases du modèle 02 v1. Le PDF reprendra les TP et les repères APP/VM essentiels, sans le discours oral ni les notes privées. Le futur PDF reprendra la séquence réelle A/B/C/D, les fichiers complets hello.sh, .dockerignore, Dockerfile, main.c, Dockerfile.single et Dockerfile.multi, les commandes, les contrôles et les résultats attendus. Lien contextuel du modèle 02 v1 à renseigner après publication vérifiée. Le registre HTTP local est limité au lab isolé ; la variante registre privé distant TLS et authentifié reste à confirmer et tester. Les résultats réels, tailles, versions et digests devront être consignés avant validation. Aucun PDF commencé.

## Repères section 04 / modèle 03
Support formateur HTML v2 livré pour relecture le 13/12/2026 ; conducteur synchronisé avec les 26 phases du modèle 03 v1. Le PDF reprendra les TP et les repères APP/VM essentiels, sans le discours oral ni les notes privées. Le futur PDF reprendra la séquence réelle A/B/C/D : couche inscriptible et persistance, volume nommé et partage, bind mount Nginx RO/RW, NFSv4 entre deux hôtes Docker. Inclure les commandes, options, contrôles et résultats attendus, et un lien contextuel vers le modèle 03 après publication vérifiée. Séparer la configuration serveur NFS PREP des opérations CLASS, documenter la topologie réelle et les droits validés. Les IP documentaires du modèle ne sont pas déployables telles quelles. Aucune preuve de TP réel ni PDF commencé.

## Repères section 05 / modèle 04
Support formateur HTML v2 livré pour relecture le 13/12/2026 ; conducteur synchronisé avec les 25 phases du modèle 04 v1. Le PDF reprendra les TP et les repères APP/VM essentiels, sans le discours oral ni les notes privées. Le futur PDF reprendra la séquence réelle A/B/C/D : drivers, bridge personnalisé et DNS, publication de ports, deux Nginx et HAProxy (pages distinctes, bind mounts RO, fichier haproxy.cfg complet, contrôle de syntaxe, round robin, health checks et reprise). Conserver le dossier ~/docker-model04 pour Compose. Inclure les commandes et options essentielles, résultats attendus, vérifications et diagnostic ; lien du modèle 04 à renseigner après publication vérifiée. Voir [SECTION_05.md](SECTION_05.md). Le PDF reste à rédiger sur instruction ; aucun résultat de TP réel confirmé.

## Repères section 06 / modèle 05
Modèle 05 v1 et support formateur section 06 v2 livrés pour relecture le 13/12/2026 ; conducteur synchronisé avec les 23 phases du modèle. Le futur PDF reprendra la séquence réelle A/B/C/D et les repères APP/VM essentiels, sans le script oral ni les notes privées. Fichiers compose.yaml, compose.data.yaml, haproxy.cfg et pages Nginx, commandes config/up/ps/logs/stop/start/down, vérification HTTP et persistance ; distinction down/-v, dépendances et santé, comparaison Compose/Swarm/Kubernetes/OpenShift. Lien contextuel à renseigner après publication vérifiée. Voir [SECTION_06.md](SECTION_06.md). Aucun test réel ni PDF commencé.
Le support section 06 inclut les fichiers complets et la reprise autonome des pages Nginx et haproxy.cfg, la validation HAProxy avant mise en service, les IDs avant/après stop/start et changement de port, le projet de volume distinct et le choix de nettoyage conservateur ou destructif facultatif. Ne pas confondre simulation et preuve de TP. URL publique du modèle 05 à renseigner.

## Repères section 07 / modèle 06
Modèle 06 V2 mono-VM livré le 13/12/2026 pour intégration staging ; support formateur 07 V2 livré pour relecture, intégration staging confiée au projet SORIA et non vérifiée ici. 23 phases inchangées. Le futur PDF reprendra la séquence réelle A1–A3, B, C, D, A4–A5, contrôleur Ubuntu natif et trois conteneurs SSH/Python, installation pipx ansible-core 2.21.7 candidate, préparation image après installation Docker, inventaires INI/YAML et motifs, compte lab, 127.0.0.1 ports 22211–22213 vers 22, clé dédiée générée dans .state, vérification des clés hôtes via Docker local, SSH, ping et idempotence du module file. Inclure fichiers complets et commandes essentielles de la V2, diagnostic, résultats attendus et URL vérifiée. Aucune IP documentaire ni clé privée. La recette de référence SSH/Ansible/HAProxy et idempotence a réussi ; le parcours manuel pipx à froid n'est pas encore validé. Voir SECTION_07.md. VM propre au début du cours, pas de Docker ni Ansible préinstallés. Aucun PDF commencé.
Le conducteur V2 (26 écrans, 116 instructions) est la référence pédagogique pour le futur PDF. Reprendre la préparation B5/D1/D2, les sept fichiers publics, les deux inventaires, commandes SSH/ping/stat/file et leurs contrôles sans notes privées. Version pipx à éprouver à froid ; ne pas anticiper la rédaction du PDF.

## Mise à jour du contrat NFS — 14/12/2026
Recette NFS mono-VM réussie, remplace le contrat multi-hôtes des anciens repères section 04. Le futur PDF devra reprendre la V2 du modèle 03 et le support 04 V3 (non encore produits), deux volumes local distincts sur même moteur, export natif loopback NFSv4.2, UID/GID1000:1000, root_squash, RO et persistance après retrait/recréation. Distinguer PREP serveur et CLASS commandes Docker. Ne pas présenter deux hôtes indépendants ni simuler un résultat réel. Voir MONO_VM_VALIDATION.md et SECTION_04.md. Aucun PDF commencé.

Modèle 03 V2 livré le 14/12/2026 ; 26 phases, 96 assertions. Le futur PDF devra reprendre le contexte D révisé, PREP NFS séparée du TP, deux volumes distincts sur même moteur, NFSv4.2 loopback, RO/root_squash et persistance ; ne pas reprendre les IP documentaires ni la topologie deux hôtes de la V1. Attendre conducteur 04 V3 et URL vérifiée. Aucun PDF commencé.

## Repères NFS définitifs pour la future rédaction — support 04 V3
Support 04 V3 livré le 14/12/2026, synchronisé avec modèle 03 V2 : 27 écrans, 123 instructions, 24 captures, parcours A/B/C conservé, D1–D7 mono-VM et protections/erreurs. Le futur PDF reprendra les commandes et contrôles CLASS (incluant les deux protections D5, persistance D6/D7 et nettoyage ciblé), sans notes PREP privées ; expliquer que le serveur natif est préparé avant ce TP, Docker et Ansible restent absents au début de la formation. Lien public à vérifier. Aucun PDF commencé.

## Nouvelle orientation en discussion — 14/12/2026
Le support apprenant web dans Matières devient la priorité : cours complet, TP et contrôles portables selon profil, simulations épurées liées au cours. Le PDF prévu auparavant n'est ni annulé ni confirmé dans la nouvelle architecture ; décision à revoir. Les repères historiques ci-dessus restent des sources de contenu et de traçabilité, pas un plan de rédaction approuvé. Voir [cadrage de refonte](LEARNING_ARCHITECTURE_REDESIGN.md). Aucune rédaction ni migration avant validation explicite.
