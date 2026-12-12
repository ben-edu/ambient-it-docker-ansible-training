# Section 03 — Images, Dockerfile, Registry & Multi-stage build

Statut : support formateur HTML livré pour relecture, à la demande du formateur le 12/12/2026, sur la base du modèle 02 v1. Aucun TP Docker réel exécuté. La demande autorise la conception du support, pas la validation technique ni la publication définitive.

## Progression
| Unité | Contenu | Durée indicative |
|---|---|---:|
| 3.1 / A | Alpine 3.23, inspect/history, deux conteneurs, écriture isolée et suppression ciblée | 11 min |
| 3.2 / B | Contexte, hello.sh, .dockerignore, Dockerfile (FROM, RUN, COPY, CMD), build, run, cache | 24 min |
| 3.3 / C | Registre de lab local registry:3, tag, push, manifeste, retrait des références locales, pull et exécution | 16 min |
| 3.4 / D | Programme C statique minimal, Dockerfile.single et Dockerfile.multi, build et comparaison réelle | 16 min |
| Synthèse | État de sortie, questions, transition vers volumes | 2 min |

Total 69 min indicatives, non mesurées, marge 10–15 min. Variante registre privé distant 5–10 min supplémentaires si préparée. Les 23 écrans (21 captures du modèle 02 v1) conservent le style de la section 02. Fichier livré localement Docker_Ansible_Section_03_Formateur.html, non publié dans le dépôt public. Les commandes et configurations sont indépendantes du site ; repères précis de projection A/B/C/D. Contrôles Chromium effectués : navigation sur les 23 écrans, sommaire, notes, zoom, copie avec fallback, projection et masquage de la fiche PREP, largeur mobile, aucune erreur JS relevée pendant ces essais.

## Contrats de lab
- Ubuntu isolée, Docker et BuildKit installés lors de section 02, terminal utilisateur sudo, accès dépôts/registre, nano ou éditeur graphique, curl sur hôte.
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
