# Section 06 — Docker Compose et introduction à l'orchestration

> **Archive technique et pédagogique — non prescriptive depuis la refonte du 14–15/12/2026.** Les statuts, anciens découpages, conducteurs, modèles, minutages et points de reprise ci-dessous sont des traces historiques, pas le parcours actif. Conserver les preuves sans réinterpréter un ancien résultat. Pour toute nouvelle conception : [PROJECT_RULES](../../PROJECT_RULES.md), [HANDOFF](../../HANDOFF.md), [ROADMAP](../../ROADMAP.md), [matrice actuelle](SUPPORT_PARTICIPANT.md) et [contrat Script formateur](SCRIPT_FORMATEUR_RULES.md). Le cours web reste complet ; la V1 privée est préparée avant et testée pendant chaque recette, puis consolidée après preuves selon le contrat actuel.

Statut : modèle 05 v1 livré ; support formateur HTML v2 livré pour relecture le 13/12/2026 ; première version livrée le 12/12/2026. Aucun TP réel exécuté.

## Modèle 05
HTML autonome SORIA_Docker_Modele_05_v1.html et archive SORIA_Docker_Modele_05_v1_Sources.zip (modules, tests, README et fichiers lab). Pas de terminal simulé, aucun accès Docker. Quatre contextes, 23 phases :
- A (5) : traduction du TP HAProxy manuel en services, images, montages, réseau, ports et dépendances Compose.
- B (8) : vérifications, config, up, ps/logs, HTTP, stop/start, modification de port et up, down ; réseau non déclaré et conflit de port.
- C (6) : projet séparé, volume nommé, écriture, down, up, lecture et variante destructive down -v.
- D (4) : Compose, Swarm, Kubernetes, OpenShift, perte d'un nœud (comparaison conceptuelle uniquement).

## Contrat de lab
- Ubuntu isolée, Docker Engine avec plugin Compose et sudo, curl, éditeur. Reprendre ~/docker-model04/a/index.html, b/index.html et haproxy.cfg sans changer les noms DNS attendus. Le ZIP contient ces fichiers et les deux YAML. Vérifier ports et noms, nettoyer uniquement les ressources du TP manuel avant Compose. Ne pas écraser les fichiers existants.
- Projet compose05 (name:), services net04-a, net04-b et proxy, bridge compose05_lb ; nginx:alpine et haproxy:3.2-alpine, bind mounts RO relatifs, proxy seul publié en 127.0.0.1:8083:80 (variante 8090, modification vers 8084 supposé libre). Pas de container_name. depends_on simple n'attend pas la santé HTTP. Valider HAProxy avec compose run --rm --no-deps proxy haproxy -c après démarrage des backends, puis vérifier HTTP après convergence. Vérifier DNS et recharger/redémarrer HAProxy si IP backend modifiée.
- Projet séparé compose05-data (-p et -f compose.data.yaml), alpine:3.23, volume compose05-data_data, message bonjour-compose. Down conserve le volume ; down -v uniquement pour données jetables après vérification. Pas de prune.
- Orchestration : pas de TP cluster, pas de promesse de reprise automatique garantie ; capacité, quorum, stockage et configuration conditionnent le placement. Compose sur un moteur ne replanifie pas sur un second nœud. Les manifests Kubernetes et la configuration Swarm diffèrent du fichier Compose.
- Tests effectués : 74 assertions, Chromium sur 23 phases via set_content (navigation, sélection, paramètres, HTTP, stop/start, erreurs, volumes, orchestration, lecture/pause, zoom, mobile), analyse statique des deux YAML avec PyYAML. Aucun test Docker Compose réel ni publication site/vidéoprojecteur. Les états sont des instantanés pédagogiques indépendants, non une trace réelle.
- Temps, versions, digests, commandes et résultats réels à relever en PREP. Support formateur livré ; PDF à concevoir sur instruction.

## Références
https://docs.docker.com/reference/compose-file/
https://docs.docker.com/compose/how-tos/networking/
https://docs.docker.com/compose/how-tos/startup-order/
https://docs.docker.com/reference/cli/docker/compose/up/
https://docs.docker.com/reference/cli/docker/compose/down/
https://docs.docker.com/engine/swarm/stack-deploy/
https://kubernetes.io/docs/concepts/overview/
https://docs.redhat.com/en/documentation/openshift_container_platform/

## Livraison initiale du support formateur (v1)
Fichier local Docker_Ansible_Section_06_Formateur.html, 27 écrans, 24 captures du modèle 05, 3,3 Mo, non publié dans le dépôt public. Scripts oraux autonomes, commandes copiables, fichiers YAML complets, haproxy.cfg et procédure de reprise sans écraser les fichiers, deux fiches PREP masquées en projection. Contrôle Chromium via set_content : navigation des 27 écrans, 24 images chargées, notes, zoom, copie, projection privée, largeur mobile ; aucune erreur JS relevée lors de ces essais. Contrôle visuel de l'écran d'observation du projet. Aucun test Compose/HAProxy réel.

| Unité | Durée indicative |
|---|---:|
| 6.1 / A — Du manuel au déclaratif | 16 min |
| 6.2 / B — Déploiement et cycle de vie | 35 min |
| 6.3 / C — Volumes avec Compose | 16 min |
| 6.4 / D — Introduction à l'orchestration | 12 min |
| Synthèse et transition Ansible | 2 min |

Total 81 min non mesurées, marge 10–15 min. Contrôle HAProxy après lancement des backends, avant up complet : cohérent avec l'inspecteur du modèle. Comparer les IDs pour stop/start et modification du port ; ne pas garantir la conservation des IDs si d'autres paramètres changent. Parcours de nettoyage conservateur par défaut ; down -v facultatif uniquement sur données jetables vérifiées. Orchestration conceptuelle sans TP cluster, pas de test de haute disponibilité. Les résultats, versions et durées restent à valider en PREP.

## Révision v2 — conducteur détaillé (13/12/2026)
Fichier local Docker_Ansible_Section_06_Formateur_v2.html (3,3 Mo), 27 écrans, 90 instructions APP/VM/VÉRIFIER/PREP. 24 captures, commandes, configurations et scripts originaux conservés ; scripts complets dépliables. Guidage par libellés réels : contexte, phase, composant, paramètre, zone à observer, discours, commande réelle et contrôle. Les phases restent des instantanés ; les paramètres recalculent l'état, les erreurs bloquent les phases suivantes. Stop/Start alterne deux instantanés ; exécuter stop puis start séparément et comparer les IDs. Port initial 8083 ou 8090, modification vers 8084 sous réserve de disponibilité ; adapter les commandes réelles. Préparer les backends puis vérifier HAProxy avant up complet. Réseau invalide et port occupé simulés seulement. Down et down -v sont deux choix alternatifs ; conserver les données par défaut. Perte de nœud simulée uniquement, pas de TP cluster. Deux fiches PREP masquées en projection.

Contrôles rejoués : 74 assertions du modèle et test-browser.py contre le HTML original (23 phases, sélection, paramètres, HTTP, stop/start, erreurs, volumes, orchestration, lecture/pause, zoom, mobile). Support contrôlé dans Chromium via set_content : navigation des 27 écrans, 90 instructions, 24 images chargées, volet oral, copie, zoom, projection privée et largeur mobile ; aucune erreur JS relevée. Contrôle visuel de l'écran HTTP. Aucun TP Compose/HAProxy réel exécuté. Modèle inchangé ; fichier HTML formateur non publié dans le dépôt public.

Durée cible 85–95 min, nominal 90 min (A 18, B 39, C 19, D 12, synthèse 2), marge 10–15 min. Temps estimés non mesurés. Relecture attendue.

14/12/2026 — le formateur demande la suite après section 05, sans approbation visuelle distincte de celle-ci ; Jenkins dev #383 success sur 79496f09, aucune Action retournée lors du contrôle. Section 06 conçue sur SORIA dev 4bb268382ebdaac49e57491c37e20651c36c241d, 14 fichiers vérifiés, main 8488dd70 identique. Leçon docker/06-compose (~90 min estimées, testedWith vide) : réutilisation ~/docker-model04/a/index.html, b/index.html et haproxy.cfg ; deux YAML complets issus du modèle historique 05 (compose05, services net04-a/net04-b/proxy, réseau lb, port 8083 puis 8084 ; compose05-data, writer et data). Config, lancement des backends, validation HAProxy -c avec compose run --rm --no-deps, up, ps/logs, HTTP, stop/start et comparaison IDs, changement du port et up, down ; volume nommé et lecture après recréation, down -v destructif uniquement en variante. Comparaison Compose/Swarm/Kubernetes/OpenShift sans TP cluster ni promesse de reprise ; lien vers modèle Kubernetes existant, non modifié. Sources exactes : SECTION_06 et content.js/model.js historiques du site ; fichier formateur HTML privé non consulté. Deux vues nouvelles du modèle central (compose 8 phases, compose-data 6), HAProxy réutilisé avec retour contextualisé ; 13 vues au total, ancien modèle 05 retiré du build et catalogue, historique conservé. Ancien modèle Ansible 06 reste preview séparé. Tests état, navigateur, liens et isolation ajoutés ; résultats CI/Jenkins sur le nouveau SHA à relever. Aucun TP réel ni durée mesurée, aucun support vocal nouveau, aucune promotion production. Prochaine action : vérifier CI/Jenkins/staging, relecture finale du bloc Docker, puis conception Ansible conformément au référentiel ; recette réelle de l’ensemble et oral privé restent des phases ultérieures.
