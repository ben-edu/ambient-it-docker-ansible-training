# Section 03 — Images, Dockerfile, Registry & Multi-stage build

> **Archive technique et pédagogique — non prescriptive depuis la refonte du 14–15/12/2026.** Les statuts, anciens découpages, conducteurs, modèles, minutages et points de reprise ci-dessous sont des traces historiques, pas le parcours actif. Conserver les preuves sans réinterpréter un ancien résultat. Pour toute nouvelle conception : [PROJECT_RULES](../../PROJECT_RULES.md), [HANDOFF](../../HANDOFF.md), [ROADMAP](../../ROADMAP.md), [matrice actuelle](SUPPORT_PARTICIPANT.md) et [contrat Script formateur](SCRIPT_FORMATEUR_RULES.md). Le cours web reste complet ; la V1 privée est préparée avant et testée pendant chaque recette, puis consolidée après preuves selon le contrat actuel.

**Historique des sources (avant refonte apprenant) :** support formateur HTML v2 livré pour relecture le 13/12/2026, sur la base du modèle 02 v1 ; première version livrée le 12/12/2026. Aucun TP Docker réel exécuté. La demande autorise la conception du support, pas la validation technique ni la publication définitive.

## Progression initiale (v1, remplacée pour le minutage par la v2)
| Unité | Contenu | Durée indicative |
|---|---|---:|
| 3.1 / A | Alpine 3.23, inspect/history, deux conteneurs, écriture isolée et suppression ciblée | 11 min |
| 3.2 / B | Contexte, hello.sh, .dockerignore, Dockerfile (FROM, RUN, COPY, CMD), build, run, cache | 24 min |
| 3.3 / C | Registre de lab local registry:3, tag, push, manifeste, retrait des références locales, pull et exécution | 16 min |
| 3.4 / D | Programme C statique minimal, Dockerfile.single et Dockerfile.multi, build et comparaison réelle | 16 min |
| Synthèse | État de sortie, questions, transition vers volumes | 2 min |

Total 69 min indicatives, non mesurées, marge 10–15 min. Variante registre privé distant 5–10 min supplémentaires si préparée. Les 23 écrans (21 captures du modèle 02 v1) conservent le style de la section 02. Fichier livré localement Docker_Ansible_Section_03_Formateur.html, non publié dans le dépôt public. Les commandes et configurations sont indépendantes du site ; repères précis de projection A/B/C/D. Contrôles Chromium effectués : navigation sur les 23 écrans, sommaire, notes, zoom, copie avec fallback, projection et masquage de la fiche PREP, largeur mobile, aucune erreur JS relevée pendant ces essais.

## Contrats de lab
- Contrat actuel : environnement Linux compatible et isolé, Docker local et BuildKit installés lors de section 02, droits adaptés (sudo si nécessaire), accès dépôts/registre, éditeur et curl sur hôte. Ubuntu est le profil de référence, non exigence universelle.
- Répertoires ~/docker-model02/alpine et ~/docker-model02/multi ; fichiers identiques au modèle à l'état initial, variante message v2 pour le cache.
- Les contextes du simulateur sont indépendants ; le parcours réel B→C utilise l'image effectivement construite.
- Registre de lab non authentifié HTTP, uniquement 127.0.0.1:5000, aucun accès distant. Ne pas exposer ni désactiver TLS pour un registre distant. La variante catalogue décrit login, tag, push, pull, exécution et logout sur registre privé TLS à confirmer, avec hôte et dépôt fournis sans secrets. Local seul ne prouve pas l'objectif de registre privé distant. Si indisponible, noter le manque ; ne pas annoncer un TP validé.
- Vérifier noms/ports/images avant suppression ; pas de prune global ni de force sur image rm. Retirer le registre uniquement si aucune donnée à conserver ; -v retire les volumes anonymes associés. Conserver les fichiers et images utiles.
- Versions et digests, commandes, accès, durée, taille et tests réels à relever en PREP sur VM isolée. Aucun résultat de taille ou de durée inventé.

## Références
https://docs.docker.com/reference/dockerfile/
https://docs.docker.com/build/cache/invalidation/
https://docs.docker.com/build/building/multi-stage/
https://docs.docker.com/build/ci/github-actions/local-registry/

## Révision v2 — conducteur détaillé (13/12/2026)
Fichier local Docker_Ansible_Section_03_Formateur_v2.html, 23 écrans, 104 instructions APP/VM/VÉRIFIER/PREP. Captures, commandes, configurations et scripts oraux originaux conservés ; anciens scripts dépliables. Guidage par libellés exacts du modèle 02 v1 : contexte, phase, composant, état pédagogique, paramètres de cache/registre/compilation, discours associé, manipulation réelle et contrôle. Les paramètres recalculent la phase courante ; les erreurs peuvent ramener à la première phase bloquée. Les deux phases du push correspondent à une seule commande réelle. En multi-stage, ne pas refaire les builds du bloc récapitulatif du modèle. La variante privée distante reste conditionnée à la préparation du registre approuvé ; pas de substitution du registre local à cet objectif.

Contrôle Chromium via set_content : parcours des 25 phases, sélection des composants, paramètres de cache, erreur COPY, refus/indisponibilité registre, références de tag, choix single/multi et erreur de compilation ; support : navigation 23 écrans, 104 étapes, chargement des 22 images (21 captures et un visuel complémentaire), volet oral, zoom, copie, projection avec fiche PREP masquée, largeur mobile. Aucune erreur JS relevée pendant ces essais. Aucun Docker réel exécuté. Modèle inchangé. Fichier non publié dans le dépôt public.

Durée cible révisée 75–85 min, nominal 79 min hors incidents et variante distante ; marge 10–15 min, variante distante 5–10 min si préparée. Temps estimés et non mesurés. Relecture attendue.

## Refonte apprenant active
14/12/2026 — le formateur approuve la section 02 et demande de terminer tout le parcours apprenant web avec ses modèles, ensuite recette réelle de l’ensemble des TP, puis supports vocaux privés section par section. Réutilisation transversale : lien vers vue/phase utile et retour à l’ancre appelante, commentaire oral limité au périmètre pertinent ; matrice dans SUPPORT_PARTICIPANT.md. Règles actives PROJECT_RULES, LEARNING_ARCHITECTURE_REDESIGN, SUPPORT_PARTICIPANT, PROJECT_ENTRYPOINT consolidées ; historique préservé dans Git. Parent site ae6a5a48 : trois Actions success et Jenkins #379 success. Section 03 sur dev SORIA 68018b1fd7b3d94ae9d1a765ee285752eea7607e : 16 fichiers vérifiés par diff, main 8488dd70 identique. Leçon 02-le-conteneur conservée (route/ID), révisée avec Alpine 3.23, noyau/processus PID1, deux instances, écritures, arrêt/recréation/suppression ; nouvelle 03-images : hello.sh/.dockerignore/Dockerfile, cache, registre local loopback registry:3, variante distante TLS conditionnelle, main.c/Dockerfile.single/Dockerfile.multi, comparaison sans chiffres inventés. Durées 20+65 min estimées, testedWith vide. Modèle 02 quatre vues A/B/C/D, diagramme/inspecteur, animations, états, variantes cache/registre/compilation, moteur historique et sources conservés ; staging-only, CTA contextuels conditionnels. Modèle 01 rappel noyau/runtime depuis conteneur, retour allowlisté, défaut conservé. Aucune autre leçon ni autre modèle modifiés. Tests publication/browser étendus, workflows 49278931059, 49278930934, 49278930960 en cours au contrôle, Jenkins pas encore confirmé. Aucun TP réel ni nouveau support vocal. Prochaine action : relever CI/Jenkins exacts, vérifier staging et soumettre section 03 au formateur ; ensuite section 04. Registre distant authentifié à préparer et tester, HTML privé formateur exact non repris. Gel main et garde delta maintenus.

Contrôle complémentaire de 68018b1f : Repository validation 49278930934 success et BTS production publication QA 49278931059 success (build production et preview). Browser QA 49278930960 en cours (Kubernetes et navigation success, Docker regression en cours) ; Jenkins dev #380 pending. Pas de preuve finale de déploiement ni d'approbation visuelle de section 03.
