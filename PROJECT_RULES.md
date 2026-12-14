# Règles de collaboration

- Source de vérité technique : ce dépôt. À chaque reprise lire seulement le point d'entrée, le handoff et les fichiers du bloc concerné.
- Le formateur choisit le rythme, le contenu, le format des supports et le prochain bloc. Son dernier retour explicite prime. Ne pas inventer d'accord ni imposer un gabarit.
- Présentation pédagogique en français accessible, accompagnement en persan à la demande. Expliquer le besoin et les mécanismes avant les manipulations, les commandes essentielles et leurs résultats ; exemples concrets et diagnostic guidé.
- Distinguer PREP technique et CLASS, théorie, démo et TP ; éviter les dépendances artificielles entre exercices indépendants. Utiliser uniquement des environnements de lab isolés ; aucune opération sur une infrastructure de production.
- Ne déclarer un test réussi qu'avec preuves réelles, versions, conditions et limites. Un résultat attendu n'est pas un résultat observé. Dimensionnement des VM après mesures, pas par hypothèse.
- Après une décision durable ou un test, mettre à jour le handoff et les preuves pertinentes. Ne pas dupliquer l'historique.
- Dépôt public : exclure identifiants, secrets, données de participants, documents contractuels, finance et communications privées. Les sources publiques sont liées, pas recopiées intégralement. Séparer les supports diffusables des corrigés/notes confidentielles (ces derniers hors dépôt public).

## Principes de conception pédagogique validés le 12/12/2026

- Concevoir section par section, puis soumettre chaque section à la relecture et aux corrections du formateur. Enregistrer les supports définitifs après son accord explicite ; ne pas passer à la suivante sans son accord.
- Utiliser dans chaque section des visuels pédagogiques utiles (schémas d'architecture, flux, diagrammes, graphiques, illustrations), adaptés au sujet et intégrés à l'explication pour le formateur comme pour les participants. Le choix du type et de la conception du visuel est délégué à l'assistant.
- Rédiger le discours pédagogique en français très oral, conversationnel et naturel, avec des mots courants et des phrases courtes, faciles à prononcer et à dire à voix haute. Expliquer les termes techniques nécessaires sans jargon superflu.
- Au début de chaque section et sous-section, expliciter l'objectif, le besoin, ce que l'on va faire et pourquoi ce choix est pertinent, selon le contexte. Privilégier la pratique, sans sacrifier les explications conceptuelles et techniques ni le sens des manipulations.
- Les participants utiliseront des VM Ubuntu avec interface graphique. Les caractéristiques exactes et les ressources restent à vérifier dans les documents et par des mesures ; ne pas les présumer.
- Préparer les VM avant la formation uniquement pour éviter les pertes de temps. Ne jamais masquer, préexécuter à l'insu des participants ou supprimer une étape qui constitue un objectif pédagogique. Séparer explicitement PREP et CLASS et documenter ce qui est préparé et pourquoi.
- Éviter les scripts d'automatisation opaques dans le parcours normal. Les scripts de préparation/récupération d'un état de lab à une étape donnée sont réservés au secours (panne ou environnement bloqué) ; les documenter et les tester avant usage. Cette règle ne supprime pas l'apprentissage explicite des scripts ou de l'automatisation lorsque ceux-ci constituent le sujet du cours.
- Privilégier des commandes courtes, utiles et compréhensibles ; éviter les longues chaînes, filtres, arguments et commandes sans apport pédagogique. Si une commande complexe est réellement nécessaire, expliquer son rôle et la décomposer lorsque possible.
- Intégrer la gestion du temps à la conception et à l'exécution : privilégier les manipulations à valeur pédagogique, anticiper les temps d'attente et les incidents, sans escamoter les apprentissages.
- Pour compléter les documents, consulter de façon ciblée les dépôts Ambient IT Kubernetes et Pilotage si un besoin concret le justifie, en distinguant les pratiques réutilisables des contraintes spécifiques à Docker & Ansible ; ne transférer aucune donnée privée dans ce dépôt public.

## Précisions du formateur — 12/12/2026

- Le catalogue de référence Ambient IT (synthèse dans docs/requirements/CATALOGUE.md, annexe du 11/11/2026 prioritaire) détermine le périmètre et les objectifs. Ne pas substituer un programme générique. Le formateur a confirmé que la synthèse disponible suffit pour commencer ; signaler les détails non vérifiables.
- Échanger et produire les supports entièrement en français à partir de cette décision. Le discours oral du formateur doit rester naturel et très simple, mais être complet, détaillé et suffisamment riche pour permettre au formateur de sélectionner lui-même ce qu'il dira en classe.
- Proposer un temps cible réaliste par section et sous-section, distinguer le noyau indispensable des compléments facultatifs et préserver tous les objectifs clés du catalogue sur les 21 h. Ne pas confondre longueur du script de référence et durée de prise de parole.
- Pour chaque manipulation pratique (installation, configuration, commandes), documenter précisément les prérequis, machine et contexte, objectif, étapes, syntaxe et interprétation de chaque commande/option utile, résultat attendu, vérification et diagnostic pertinent. Ne pas présenter un résultat attendu comme observé. L'installation de Docker est à prévoir comme bloc de conception distinct ; méthode et versions à confirmer.
- Examiner de manière indépendante les propositions du formateur, argumenter les alternatives utiles sans acquiescement systématique. Pour les demandes d'avis ou d'analyse, répondre de manière synthétique ; réserver le détail aux supports pédagogiques et aux opérations pratiques.

## Ajustements de méthode après relecture de la section 01 — 12/12/2026

- Travailler désormais par petites sous-sections : présenter une seule unité à la fois, attendre sa validation avant de poursuivre, même à l'intérieur d'une section. Conserver les textes appréciés, sauf adaptation nécessaire aux transitions.
- Distinguer les notes de conception du discours oral : le formateur parle avec assurance, sans exposer systématiquement ses choix de préparation, propositions de progression ou intentions de conception. Intégrer naturellement les objectifs et le besoin au discours, sans imposer de titre « Objectif » à chaque partie ; expliciter un objectif séparément seulement lorsque cela aide réellement.
- Privilégier une ouverture narrative courte et engageante, un problème concret avant ses solutions et des techniques de narration (questions ouvertes, suspense pédagogique, réponse différée par une manipulation). Prévoir en notes formateur les réponses techniques anticipées aux questions éventuellement posées immédiatement.
- Pour les visuels, privilégier la clarté explicative et la qualité plutôt que la quantité ; comparer visuellement les architectures et, lorsque pertinent, utiliser une animation avant/après, sans présenter les VM comme incapables par principe de répondre aux besoins.
- Pour la découverte des mécanismes Linux (namespaces et cgroups), envisager des commandes simples et utiles, expliquées en détail, permettant aussi d'observer le niveau Linux du groupe. Introduire les questions avant les réponses pratiques.

## Supports distincts et visuels — décision du 12/12/2026

- Remplacer les animations automatiques par des visuels statiques séparés, défilés manuellement par le formateur. Associer le discours oral à chaque image ; ne pas ajouter le logo Ambient IT. Cette décision remplace la suggestion antérieure de motion design.
- Concevoir deux supports distincts : formateur (script oral détaillé, transitions, notes techniques et secours), participant (concepts synthétiques et visuels validés réutilisables, TP comme partie principale, commandes, configurations et interprétations). Structure provisoire dans [SUPPORT_PARTICIPANT.md](docs/pedagogy/SUPPORT_PARTICIPANT.md), à enrichir progressivement sans rédiger le support participant avant instruction.

## Révision du périmètre Linux — 12/12/2026
- Pour cette formation, remplacer les manipulations Linux autonomes envisagées (namespaces, cgroups) par une explication conceptuelle brève et un visuel. La décision remplace les consignes antérieures de découverte pratique Linux. Réserver l'approfondissement à une future ressource facultative liée depuis le support participant. Recentrer immédiatement la suite sur Docker, les images et l'installation.

## Style des visuels à partir de la section 02
- Revenir aux schémas techniques épurés du premier projet (couches, blocs, flèches, libellés courts, couleur fonctionnelle), plutôt qu'aux infographies récentes. Conserver les visuels fixes et la progression contrôlée par le formateur.

## Stratégie pratique et application participant — 12/12/2026
- Donner le besoin en une ou deux phrases avant la manipulation, expliquer les commandes essentielles pendant leur exécution, puis interpréter le résultat et approfondir seulement selon le besoin. Garder les explications complètes dans les supports.
- Démarrer avec des VM participantes sans Docker ni image Nginx préchargée. Installer Docker Engine puis transférer l'ancienne démonstration Nginx (1.6) dans la section 02 ; ne pas la supprimer.
- Application web pédagogique participant à prototyper via Google AI Studio Build : installation guidée, premier conteneur, architecture et flux interactifs pilotés manuellement, commandes copiables, explications courtes et résultats attendus. La simulation ne déclenche aucune commande réelle ; les participants exécutent dans leurs VM. Les scripts formateur restent distincts et conçus par micro-unités. Les animations interactives manuelles de cette application sont autorisées, pas de motion design automatique imposé.
- Construire le socle de l'application et le premier module seulement ; étendre au fil des validations, avec contenu versionné et vérifié en lab. Aucun secret ni accès Docker distant ; aucune dépendance à un modèle IA à l'exécution si non nécessaire.

## Trois ressources complémentaires
Le support formateur HTML, le support participant autonome (PDF ou HTML, à décider) et l'application interactive sur le site du formateur sont distincts et synchronisés par le référentiel commun. Le support participant contient les commandes essentielles et des liens contextuels vers l'application. Le support formateur reste séparé, sans notes privées diffusées aux participants.

## Simulateurs indépendants — nouvelle organisation validée le 12/12/2026
- Remplacer le projet d'une application unique couvrant les trois jours par des simulateurs indépendants, intégrés à la collection « Simulateurs » du site SORIA Académie. Chaque simulateur possède son moteur d'état, son URL, ses tests et sa publication indépendants ; mutualiser le design, les composants graphiques, l'inspecteur et les mécanismes d'animation ; aucun terminal simulé.
- Ordre de travail obligatoire à partir du modèle 01 : le simulateur est conçu et corrigé dans le projet pédagogique, puis remis en HTML autonome et sources pour intégration dans le projet du site SORIA Académie ; le formateur autorise ensuite le support correspondant. Examiner son fonctionnement réel et ses limites, puis concevoir ici le support formateur correspondant, par micro-unités. Ne pas anticiper le support d'un modèle non transmis.
- Le support participant PDF autonome reste prévu en complément des simulateurs. Ajouter des liens contextuels vers leurs URL réelles une fois publiées ; ne pas inventer d'adresses. Ne pas commencer le PDF avant instruction.
- Le découpage provisoire des neuf modèles est dans SUPPORT_PARTICIPANT.md. Préserver la couverture du catalogue, notamment l'orchestration et les commandes ad hoc. La numérotation des modèles est distincte de celle des sections du support formateur. Ces décisions remplacent les consignes antérieures relatives à l'application monolithique et à la conception parallèle des supports.

## Pilotage et livraisons — règle actuelle
- Le formateur a demandé que chaque livraison, décision durable, validation ou résultat de test soit enregistré immédiatement dans le dépôt. ROADMAP.md est le registre synthétique des jalons, HANDOFF.md décrit uniquement l'état actuel et la prochaine action, docs/pedagogy/SECTION_XX.md décrit le bloc et ses contrats de lab, SUPPORT_PARTICIPANT.md conserve les repères du futur PDF. Ne pas empiler d'anciens états contradictoires dans le handoff.
- Le modèle doit rester un diagramme architectural interactif avec inspecteur contextuel, sans terminal simulé, backend ni accès aux VM. Livrer HTML autonome et sources ; le projet site se charge de l'intégration. Le support formateur HTML suit le modèle mais reste autonome. La livraison d'une section complète est autorisée lorsque le formateur la demande explicitement ; le document est découpé en micro-unités. Aucune section suivante anticipée.
- Distinguer et dater : livré pour relecture, approuvé explicitement, tests de simulation, tests réels en lab, publication vérifiée. Le passage à la suite ne prouve pas une validation technique. Les URL publiques sont enregistrées seulement après vérification. Pas de scripts/notes formateur confidentiels dans le dépôt public.
- Cette règle remplace les anciennes consignes de terminal simulé, de développement uniquement dans l'autre projet et de progression exclusivement par une micro-unité lorsque le formateur demande une section HTML entière.

## Guidage précis des simulateurs — 13/12/2026
Le formateur conserve sa propre section 01 théorique, sans modification. À partir de la section 02, le conducteur doit guider exactement les participants dans chaque simulateur : contexte, opération et phase avec libellés de l'interface, clic sur composant/paramètre, zone à observer (diagramme/inspecteur), phrase orale au moment du clic, commande réelle et contrôle avant poursuite. Séparer visuellement APP, VM et VÉRIFIER ; ne jamais confondre l'état fictif et le résultat réel, ni faire exécuter une commande une deuxième fois pour rejouer l'animation. Utiliser la navigation manuelle et conserver les compléments oraux dépliables. Vérifier les routes dans la version exacte du modèle, et conserver les supports autonomes. Appliquer ce niveau de précision aux sections suivantes et réviser les supports déjà livrés sur instruction, un à la fois.

## Contrainte d'infrastructure — 13/12/2026
Contrainte confirmée par le formateur le 13/12/2026 : une seule VM Ubuntu GUI par participant. Référence historique Kubernetes (26/11) : 6 vCPU, 16 Go RAM alloués (15 GiB visibles), disque 96 Go ; sudo et SSH observés sur cette ancienne VM. Ubuntu 24.04.5 LTS confirmé par sortie actuelle du formateur. Allocation et capacités de la prochaine session à recontrôler ; ne pas assimiler l'ancienne VM à un clone Docker & Ansible validé. Préserver la VM CloudShop existante. Aucune modification de VM effectuée.
Concevoir les TP pour une seule VM par participant ; toute cible supplémentaire doit être logique/interne ou explicitement fournie et validée. Vérifier la faisabilité de tous les TP avant de poursuivre les modèles Ansible. Ne pas présumer un accès inter-VM ou un serveur NFS fourni.

## Autorisation de préparation des VM — 13/12/2026
Le formateur confirme que les VM Ambient IT peuvent être préparées et modifiées selon les besoins pédagogiques. Isoler les TP, préserver les ressources existantes hors périmètre, documenter les modifications et leur réversibilité. Ne pas confondre autorisation de préparation, disponibilité de snapshots et validation technique.

## État initial des VM participantes — rappel 13/12/2026
Le formateur réaffirme que les VM participants doivent être propres à l'ouverture du cours : Ubuntu GUI, Docker et Ansible non installés, aucune image ni cible de lab préchargée. Les installations actuelles sont exclusivement une recette sur VM de référence, non un template participant. Préparer les cibles après installation Docker en classe ; conserver l'installation Ansible comme objectif. Utiliser une base propre distincte, vérifier son état avant clonage ; ne pas cloner la VM de test.

## Priorité temporaire — cadrage du 14/12/2026
14/12/2026 — le formateur demande une refonte structurelle : Matières = cours et TP publics complets, Simulation = visualisation interactive épurée ; support formateur à adapter ultérieurement. Priorité parcours apprenant, portabilité selon capacités et profil, cours Docker existant à auditer et conserver quand pertinent. Architecture détaillée en discussion, aucune modification de site/contenu/modèle/support autorisée avant validation explicite. Modèles 07–09 suspendus sous ancien format. Voir docs/pedagogy/LEARNING_ARCHITECTURE_REDESIGN.md. Préserver toutes recettes, sources et livraisons antérieures ; aucune nouvelle validation technique.
Cette consigne suspend les règles de production séquentielle des modèles/supports jusqu'à accord sur la nouvelle architecture ; les règles de sécurité, traçabilité, séparation public/privé et validation réelle restent applicables. Ne pas présumer que l'orientation détaillée ou un profil alternatif est validé. Le public web n'est pas limité à Ambient IT ; les contraintes d'une VM propre restent celles de la session encadrée. Ne pas modifier le site dans ce projet.
