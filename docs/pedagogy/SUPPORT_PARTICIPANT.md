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
