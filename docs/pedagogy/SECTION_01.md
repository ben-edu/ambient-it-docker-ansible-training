# Section 01 — Pourquoi Docker ? Du problème à la solution

> **Archive technique et pédagogique — non prescriptive depuis la refonte du 14–15/12/2026.** Les statuts, anciens découpages, conducteurs, modèles, minutages et points de reprise ci-dessous sont des traces historiques, pas le parcours actif. Conserver les preuves sans réinterpréter un ancien résultat. Pour toute nouvelle conception : [PROJECT_RULES](../../PROJECT_RULES.md), [HANDOFF](../../HANDOFF.md), [ROADMAP](../../ROADMAP.md), [matrice actuelle](SUPPORT_PARTICIPANT.md) et [contrat Script formateur](SCRIPT_FORMATEUR_RULES.md). Le cours web reste complet ; la V1 privée est préparée avant et testée pendant chaque recette, puis consolidée après preuves selon le contrat actuel.

Statut : conception pédagogique clôturée par décision du formateur le 12/12/2026. La section 02 est autorisée. Ce document consigne le déroulé retenu et les décisions de clôture ; il n'est pas le support final mis en page ni une transcription exhaustive des scripts validés. Les visuels et scripts complets ont été remis dans la conversation et sont conservés par le formateur ; les fichiers graphiques ne sont pas archivés dans ce dépôt à ce stade. Aucun TP de cette section n'a été exécuté ni validé techniquement.

## Déroulé retenu
| Partie | Contenu retenu | Indication de durée |
|---|---|---|
| Ouverture | Récit du déploiement du vendredi et du « chez moi, ça marche » ; facultatif, 1.1 autonome | 0–2 min |
| 1.1 | Même application, environnements différents ; dépendances, versions, configuration ; interaction et transition | 5–7 min |
| 1.2 A | Installation directe ; applications et dépendances sur un Linux commun, conflit possible | 2–3 min |
| 1.2 B | Trois VM (Ubuntu, Debian, Rocky Linux), systèmes invités distincts, hyperviseur commun | 3–4 min |
| 1.3 | Quatre visuels fixes : 3 VM, 10 VM dans l'hypothèse d'une VM par application, maintenance et ressources, question de l'OS complet | 4–6 min |
| 1.4 | Quatre visuels fixes : principe, contenu du conteneur, plusieurs conteneurs sur un hôte, question de l'isolation. Cinquième visuel : noyau Linux, namespaces, cgroups | 5–7 min pour le principe ; complément bref |
| 1.5 | Pourquoi Docker ; image, conteneur, registre ; reprendre les explications de la première proposition comme demandé par le formateur | 5 min indicatives |
Les durées ne sont pas mesurées ; objectif oral condensé de la section 01 : 20–25 min, à tester. Le script détaillé reste disponible au formateur.

## Trame pédagogique à conserver
- Problème : le même code peut avoir un comportement différent lorsque les versions, bibliothèques et paramètres changent. Le besoin est de recréer un environnement cohérent, pas seulement de copier le code.
- Solutions classiques : l'installation directe reste utile ; les VM apportent une isolation avec un noyau invité propre. Dans le scénario d'une VM par application, augmenter le nombre d'applications multiplie les systèmes invités à maintenir. Les VM ne sont pas obsolètes et ne nécessitent pas systématiquement une VM par application.
- Conteneurisation : environnement applicatif séparé, avec fichiers et dépendances adaptés ; les conteneurs Linux partagent le noyau de leur hôte. Portabilité conditionnée par la compatibilité et la configuration ; pas de garantie universelle d'identité de comportement.
- Question de l'isolation : comment séparer les processus et les réseaux avec un seul noyau ? Réponse orale courte : les namespaces séparent certaines vues des ressources ; les cgroups mesurent et contrôlent notamment CPU et mémoire lorsque configurés. Ne pas approfondir les mécanismes du noyau en classe.
- Docker fournit les outils de construction, distribution et exécution. Une image est le modèle de départ ; le conteneur est une instance de ce modèle, éventuellement arrêtée ; un registre distribue les images. Docker ne remplace ni toutes les VM ni toutes les opérations de sécurité/maintenance.
- Transition : comment créer un conteneur ? Il faut un outil pour utiliser ou construire une image et créer un conteneur. Installer Docker avant les premières manipulations.

## Décisions et exclusions
- Pas de TP autonomes Linux avec unshare, namespaces réseau ou cgroups. Prévoir dans le futur support participant un lien vers un contenu Linux du formateur à publier (URL non disponible).
- Décision explicite : l'ancienne 1.6 « Première démonstration pratique » (Nginx) est transférée, non supprimée, vers la [section 02](SECTION_02.md), après installation et vérification de Docker Engine. Aucun Docker préinstallé ni image Nginx préchargée sur les VM participantes. La section 01 se termine après 1.5.
- Visuels fixes séparés et contrôlés manuellement, sans logo Ambient IT. Le style graphique demandé pour la section 02 revient aux schémas techniques épurés du premier projet de section 01, plutôt qu'aux infographies récentes.
- Supports participant et formateur distincts ; structure participant dans [SUPPORT_PARTICIPANT.md](SUPPORT_PARTICIPANT.md).
