# Section 05 — Docker Networking & HAProxy

> **Archive technique et pédagogique — non prescriptive depuis la refonte du 14–15/12/2026.** Les statuts, anciens découpages, conducteurs, modèles, minutages et points de reprise ci-dessous sont des traces historiques, pas le parcours actif. Conserver les preuves sans réinterpréter un ancien résultat. Pour toute nouvelle conception : [PROJECT_RULES](../../PROJECT_RULES.md), [HANDOFF](../../HANDOFF.md), [ROADMAP](../../ROADMAP.md), [matrice actuelle](SUPPORT_PARTICIPANT.md) et [contrat Script formateur](SCRIPT_FORMATEUR_RULES.md). Le cours web reste complet ; la V1 privée est préparée avant et testée pendant chaque recette, puis consolidée après preuves selon le contrat actuel.

Statut : support formateur HTML v2 livré pour relecture le 13/12/2026, sur la base du modèle 04 v1 ; première version livrée précédemment. Aucun TP Docker/HAProxy réel exécuté. Le support est indépendant du simulateur mais synchronisé.

## Progression initiale (v1, remplacée pour le minutage par la v2)
| Unité | Contenu | Durée indicative |
|---|---|---:|
| 5.1 / A | Drivers bridge personnalisé/par défaut, host, none ; interfaces, routes, nettoyage | 15 min |
| 5.2 / B | Deux bridges, DNS par nom, HTTP, disconnect/connect, nettoyage | 16 min |
| 5.3 / C | Ports internes/publiés, boucle locale, inspect, EXPOSE, conflits | 10 min |
| 5.4 / D | Deux Nginx, bind mounts RO, HAProxy, config, round robin, health checks, perte/reprise, nettoyage | 39 min |
| Synthèse | Flux de contrôle, DNS, HTTP ; transition Compose | 2 min |

82 min indicatives, marge 10–15 min. 28 écrans, 25 captures du modèle réel, deux fiches PREP privées. Fichier local Docker_Ansible_Section_05_Formateur.html, 3,6 Mo, non publié dans le dépôt public. Tests Chromium avec set_content : navigation des 28 écrans, 25 images chargées, notes, zoom, copie, projection privée et largeur mobile ; aucune erreur JS relevée. Contrôle visuel d'un écran HAProxy. Les temps et résultats du lab ne sont pas mesurés.

## Contrat de lab
- Ubuntu isolée, Docker Engine rootful Linux moderne et sudo ; curl, iproute2, éditeur. Images indicatives alpine:3.23, nginx:alpine, haproxy:3.2-alpine. Vérifier disponibilité, versions/digests, commandes Alpine, droits, noms net04-* et ports 8082/8083 avant classe. Ne pas créer les objets pédagogiques sur les VM participantes en PREP.
- A : bridge net04-driver, conteneur net04-driver-probe. Host/None peuvent être explorés visuellement si le temps manque. Aucun service lancé en host.
- B : réseaux net04-dns et net04-other, Nginx net04-web et client net04-client. TP réel : même réseau, test DNS/HTTP, déconnexion/reconnexion vers autre bridge, échec attendu, retour au réseau initial. Ne pas confondre changement de paramètres du simulateur et action réelle.
- C : net04-pub et 127.0.0.1:8082:80 ; alternatives modèle 8084/8090. Conflit et absence de publication représentés sans perturber de service existant. Ne pas modifier le firewall Docker à la main.
- D : réseau net04-lb, backends net04-a/net04-b, proxy net04-lb seul publié en 127.0.0.1:8083:80. Pages distinctes montées RO et fichier complet haproxy.cfg ; validation haproxy -c avant lancement. Vérifier HTTP et DNS, round robin par requêtes indépendantes, arrêt A puis B, HTTP 200 puis 503 attendus après convergence, redémarrage des deux et retour des deux réponses. inter 2s, fall/rise 2 ; aucune garantie de délai exact, alternance stricte ou HA complète. Si IP backend change, contrôler résolution et redémarrer/recharger le proxy de lab si nécessaire ; pas de resolvers dynamiques configurés.
- Nettoyer seulement les objets net04-* de ce TP. Conserver ~/docker-model04/a/index.html, b/index.html et haproxy.cfg pour le modèle 05 et la section 06 Compose. Ne pas supprimer les images ni utiliser prune global.
- Les deux fiches PREP documentent prérequis, validation et diagnostic. Si le TP reste impossible, démonstration visuelle possible mais objectif pratique non validé. Mesurer les temps, relever les preuves, versions, ports, adresses et ressources sur VM isolées.

## Références
https://docs.docker.com/engine/network/drivers/
https://docs.docker.com/engine/network/drivers/bridge/
https://docs.docker.com/engine/network/port-publishing/
https://docs.haproxy.org/3.2/configuration.html

## Révision v2 — conducteur détaillé (13/12/2026)
Fichier local Docker_Ansible_Section_05_Formateur_v2.html, 28 écrans, 101 instructions APP/VM/VÉRIFIER/PREP. 25 captures, commandes, configurations et scripts originaux conservés ; scripts complets dépliables. Guidage par libellés exacts du modèle 04 v1 : contexte, phase, composant, paramètre, zone à observer, discours associé, commande réelle et contrôle. Les phases sont des instantanés ; changement de driver ou de publication n'affecte pas la VM. Host/None facultatifs en réel ; conflit de port simulé uniquement. B : décocher le paramètre de réseau commun pour observer la séparation, réaliser disconnect/connect réellement, puis phase 6 et nettoyage ciblé distinct. D : découverte globale avant le TP, fichier HAProxy intégral, validation syntaxique puis démarrage ; boutons Nouvelle requête HTTP, phase 7 après convergence des checks, phase 8 état rétabli. Cases A/B valables pour la phase panne seulement. Pas de garantie d'alternance stricte ou de délai exact. Conserver les fichiers pour Compose. Deux fiches PREP masquées en projection.

Contrôles exécutés : test-model.mjs (58 assertions) ; test-browser.py contre le HTML original du modèle 04 v1 (25 phases, modes, DNS, publication, round robin, pannes, sélection, lecture/pause, zoom, mobile). Support contrôlé dans Chromium via set_content : navigation 28 écrans, 101 instructions, chargement des 25 images, volet oral, zoom, copie, projection privée et largeur mobile, aucune erreur JS relevée. Contrôle visuel écran round robin. Aucun Docker/HAProxy réel exécuté. Modèle inchangé, fichier non publié dans le dépôt public.

Durée cible 85–95 min, nominal 89 min (A 16, B 18, C 12, D 41, synthèse 2), marge 10–15 min. Temps estimés non mesurés. Relecture attendue.

14/12/2026 — le formateur approuve explicitement le modèle Docker unifié (dev d28f1c81, arbre aa79989c, Jenkins dev #382 success, PR #95 trois Actions et Jenkins verts) et autorise section 05. Section 05 conçue sur SORIA dev 79496f0979b23425ec1f38fdec19d0582a9ddf00, 14 fichiers vérifiés, main 8488dd70 identique. Leçon docker/05-reseaux (~90 min estimées, testedWith vide) : bridge personnalisé/intégré, host/none conditionnels, interfaces/routes, DNS et isolation/reconnexion, EXPOSE et publication 127.0.0.1:8082, HAProxy 127.0.0.1:8083 devant deux Nginx RO, fichier haproxy.cfg exact repris des sources du modèle historique 04, validation -c, round robin, health checks, arrêts/restauration, nettoyage et conservation ~/docker-model04/a/index.html, b/index.html et haproxy.cfg pour Compose. Contrat Linux natif rootful de référence, adaptation autres profils non validée. Sources CATALOGUE, SECTION_05 et modèle historique 04 du site ; fichier privé formateur V2 non repris. Pas de nouveau TP réel ni validation de durée. Modèle unique étendu à 11 vues : drivers (5 phases), dns (6), haproxy (9), trajet HTTP réutilisé (architecture phase 6, port illustratif 8080 différent du TP 8082). Choix driver, bridge commun, disponibilité backends et nouvelle requête illustrée, port occupé, pas de garantie temporelle réelle. Modèle autonome 04 retiré du build et du catalogue, sources conservées ; liens de la leçon et retours allowlistés sur modèle central. Nouveaux contrôles d'états, navigateur et publication ; code et CSS 01 de production inchangés, extensions preview-only, 05/06 anciens encore preview. Aucun changement Kubernetes, infra, main ou oral. CI/Jenkins sur le nouveau SHA à relever ; relecture section 05 avant section 06 Compose.
