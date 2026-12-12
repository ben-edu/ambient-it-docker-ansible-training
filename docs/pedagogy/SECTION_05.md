# Section 05 — Docker Networking & HAProxy

Statut : support formateur HTML livré pour relecture après demande du formateur, sur la base du modèle 04 v1. Aucun TP Docker/HAProxy réel exécuté. Le support est indépendant du simulateur mais synchronisé.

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
