# Atelier permanent SORIA — conception assistée (PED-014)

Décision formateur du 17/12/2026. Atelier auxiliaire du projet Ambient IT — Docker & Ansible, pas un projet produit indépendant. Autorité : [PROJECT_RULES](../../PROJECT_RULES.md) ; reprise : [HANDOFF](../../HANDOFF.md) ; jalons : [ROADMAP](../../ROADMAP.md).

## Mission et non-dépendance

Réutiliser les références approuvées et réduire la préparation répétitive des dossiers de conception. Google AI Studio Build est une voie proposée, non exclusive : ChatGPT, IDE, scripts et développement direct demeurent équivalents. Le contenu apprenant et les conducteurs restent modifiables sans accès à Gemini. Un quota épuisé ne suspend pas la fabrication de contenu. Aucun paiement, abonnement, clé ou appel IA runtime nécessaire au travail de référence. PED-015 ajoute une voie de conception via Gemini API et Jenkins, facultative et distincte du runtime. Les fonctionnalités de l'atelier ne sont pas un nouveau service SORIA public : pas de publication, d'accès participant ni de déploiement.

## Sources et compartiments

| Élément | Source exacte / traitement |
|---|---|
| D04 référence apprenant | Source intégrée [docker04](https://github.com/ben-edu/soria-academie-web/tree/d965bf78fa827502f12d0a32c12ec43ed32ef8e3/learning-templates/docker04) et [page](https://staging.soria-academie.fr/cours/conteneurs-docker/03-images/) ; modèle de fond/forme PED-010 ; conserver sans réécriture. |
| D05 référence apprenant | Source intégrée [docker05](https://github.com/ben-edu/soria-academie-web/tree/d965bf78fa827502f12d0a32c12ec43ed32ef8e3/learning-templates/docker05) et [page](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/) ; D05 déclaré terminé, R03/R08 préservés. |
| Préparation / règles | [Gabarit apprenant](GABARIT_SUPPORT_APPRENANT.md), [architecture](LEARNING_ARCHITECTURE_REDESIGN.md), [matrice](SUPPORT_PARTICIPANT.md), [catalogue](../requirements/CATALOGUE.md), [revue](REVUE_INTERMEDIAIRE.md), [contrat oral](SCRIPT_FORMATEUR_RULES.md), autorités actuelles. |
| Conducteurs | D02 V1 gabarit approuvé, D03 V2 référence privée ; D04 : conducteur détenu par le formateur, produit antérieurement avec ChatGPT selon son retour ; alignement exact avec le rendu approuvé à rapprocher (V1 historique non alignée). D05 : approuvé déclaré, HTML autonome et sources retrouvés dans le projet Google original et sauvegardés en privé ; comparaison exacte avec staging à terminer. D06 : le formateur rectifie le 17/12 : le conducteur n’a pas encore été créé ; à préparer uniquement au lot D06. Ne pas inventer ni réécrire les versions privées manquantes. |
| Données / confidentialité | Code apprenant exportable ; conducteurs et références privées en compartiment réservé formateur, hors sources publiques, hors bundle navigateur, hors production. Aucun accès, clé, contrat ou donnée de participant. Le dépôt technique public n'héberge pas les conducteurs. |

À chaque session, actualiser la source de vérité Git et ses SHA avant demande. Ne jamais présenter un brouillon comme une référence approuvée. Maintenir une référence immuable par leçon, isoler les candidats, ne pas muter D04/D05 pour créer D06. Réutiliser les primitives génériques quand utile ; ne pas imposer une interface rigide ni une structure pédagogique répétitive. Le contenu web est complet et le conducteur oral en français simple choisit les sous-sections sans sacrifier les exigences. Le contrat oral reste distinct de l'implémentation.

## Workflow portable

1. Préflight : relire ENTRYPOINT, RULES, HANDOFF, ROADMAP, décision et contrats, source exacte du cours et de ses simulateurs ; identifier demande, SHA, protections, critères et formats de sortie.
2. Préparer contexte commun versionné (règles, manifestes, exemples apprenants), puis lot limité aux sources de la leçon active. L'atelier conserve les références de conception, pas une copie autonome faisant autorité du site.
3. Build privé : utiliser les références pour proposer une solution, libre de mise en page dans la famille visuelle SORIA. Aperçu autonome ; préserver littéraux, IDs, ancrages, liens, accessibilité, comportements, et séparation test/simulation. Conducteur en HTML privé versionné ; version cible exacte, matrice et journal vierges, pas de publication.
4. Sortie portable : exporter code/source ZIP ou patch d'un lot, changements et dépendances, références SHA, tests / limites / preuves, conducteur séparé hors code public. Sauvegarder sources et manifeste en stockage autorisé avant la prochaine génération. Contrôler le diff ; pas de push direct AI Studio sur dev/main ni connexion large aux dépôts privés sans contrôle. Toute liaison Git doit rester isolée et sans secrets, préservant les branches canoniques.
5. Intégration par le workflow SORIA existant : revue humaine, contrôles exacts, CI et staging, approbation formateur, mise à jour des preuves et des autorités. Aucune publication production automatique. GitHub, Jenkins, Astro et l'architecture API existante ne sont pas remplacés.
6. Repli immédiat : reprendre le dernier export versionné et le même manifeste/contrat de tâche dans ChatGPT ou localement ; livrer la même forme de code et preuves. Ne pas recommencer ni changer de gabarit parce que le quota est épuisé.

## Base portable livrée le 17/12/2026

- `SORIA_Atelier_Conception_Permanent.zip` : archive privée sauvegardée dans les fichiers du projet, 79 entrées ; sources intégrées D04/D05 complètes, SHA Git vérifiés 45/45, contrats, manifeste, brief réutilisable, prévisualisation Vite autonome candidate, D02 V1 et D03 V2 privés séparés. D04/D05 finaux manquants. Vérification ZIP et séparation des dossiers OK ; build/lint/test non exécutés faute de dépendances npm locales (cache indisponible). Les sources intégrées restent celles du dev `d965bf78fa827502f12d0a32c12ec43ed32ef8e3` déjà validé CI/staging ; cela ne valide pas le nouveau wrapper.
- `SORIA_AI_Studio_Bootstrap.txt` : dossier texte de démarrage (références apprenant, règles et fichiers source, sans conducteurs privés). Préférer import exact ; si reconstitution via texte, vérifier l'export contre les sources. Ce n'est pas un import effectué.
- Google AI Studio : connexion effectuée le 17/12 ; projets originaux D04 et D05 visibles dans My apps. Création d'une copie indépendante de D05 nommée **SORIA — Atelier de conception permanent** confirmée par l'interface, aucune publication ni permission élargie. Consignes personnalisées enregistrées et relues dans Settings → Chat → Custom instructions, incluant la pédagogie, la séparation formateur/apprenant, les références Git et le repli sans quota. L'éditeur du remix reste sur Loading code après une relance ; le projet est créé mais l'import des références exactes et l'export ne sont pas démontrés. Ne pas créer un second remix ni lancer de génération inutile.
- D05 original : guide formateur autonome visible dans le code (public/guide-formateur-docker05.html, src/data/trainerScript.ts, src/utils/trainerGuideHtml.ts). Export ZIP et téléchargement depuis le preview non aboutis dans le navigateur ; récupération via sélection/copie intégrale du texte des trois fichiers. HTML sauvegardé en privé (86 495 octets, SHA256 8af9b68ab451e4ae04a9beaf01fbf55df89036a7e6b44b93031cf487a820099f). Présence du conducteur confirmée, non réécrit ; aucune preuve supplémentaire de VM, durée ou validation d'alignement. Le projet D05 original mêle conducteur et frontend ; le remix hérite potentiellement de cette structure. Aucun partage/déploiement et ne jamais utiliser tel quel comme export public ; extraire uniquement le code apprenant après vérification.
- Le formateur précise que D04 est déjà en sa possession et que D05 conducteur a été préparé par Google AI Studio. Il rectifie ensuite le 17/12 : le conducteur D06 n’a pas encore été créé. Aucun D06 parmi les six projets d'origine listés ; dernier échange D05 sur D06 arrêté par quota. Ne plus rechercher le conducteur D06 ; le préparer avec le support apprenant au lot autorisé. Aucune leçon D06 nouvelle créée, ni modification du site ou VM.

## Acceptation de la mise en place

- [ ] Références D04 et D05 réellement importées dans l'atelier privé et comparables aux versions approuvées.
- [x] Consignes permanentes enregistrées et relues dans Google AI Studio (références, contrats synthétisés, garde de confidentialité, repli).
- [ ] Contrats et manifeste complets réellement importés avec SHA, liens et statuts ; sources à actualiser avant génération.
- [ ] Gabarit oral D02 et D03 V2 accessibles dans le ZIP privé ; HTML D05 récupéré et sauvegardé en privé, import dans le remix et alignement exact à contrôler. D04 détenu par le formateur ; conducteur D06 non créé, confirmé par le formateur. Consigner les références manquantes.
- [ ] Vérifier que les fichiers privés ne sont ni publiés ni inclus dans un export apprenant, aucun secret ni runtime IA.
- [ ] Export/reprise de la base testés indépendamment de Google ; aucun changement dev/main et aucune leçon D06 créée avant instruction.
- [ ] Formateur confirme le projet privé et son usage ; finaliser l'import manquant, puis reprendre la validation du kit VM.

Documentation officielle produit : [Google AI Studio Build](https://ai.google.dev/gemini-api/docs/aistudio-build-mode). Les capacités précises, quotas et modalités d'import/export sont à vérifier au moment de l'usage.

## Automatisation standard via Jenkins — PED-015

Décision du formateur 17/12/2026 : compléter l'atelier Build par une intégration API normalisée, orchestrée par Jenkins ; ajouter un essai des Managed Agents. Le dernier échange D06 dans Build affiche une erreur de quota, ce qui explique l'arrêt de cette génération, pas nécessairement le blocage Loading code ou les téléchargements ZIP. Le tableau de limites du projet API par défaut indique Free Tier et des plafonds selon modèle ; aucun appel API réel n'a vérifié la disponibilité. Une limite Build ne démontre ni l'absence ni la disponibilité d'un quota API. Le formateur indique ne pas disposer de token AI Studio : distinguer la clé d'authentification des tokens de consommation.

Architecture cible : brief formateur/ChatGPT → Jenkins dédié → adaptateurs Gemini Developer API / Managed Agents → artefacts candidats et contrôles → revue humaine → intégration normale GitHub/CI SORIA. Google AI Studio Build (interface, export ou Git isolé) reste complémentaire ; pas d'API publique de pilotage de ses projets Build identifiée. Aucun couplage runtime ou production.

| Étape | Travail restant / critère de sortie |
|---|---|
| 1 — connexion | Création de la clé Gemini rapportée par le formateur, non vérifiée. Le formateur déclare l'usage autorisé ; aucun plafond de dépense accordé. Préparer d'abord le dossier Jenkins isolé (connexion requise), puis le formateur saisit la clé directement dans Jenkins Credentials, Secret text `soria-gemini-api-key` à portée du dossier. Tester à blanc ; appeler ensuite un modèle réellement disponible avec une requête synthétique minimale, sans contexte métier privé, uniquement après accord de plafond si l'appel peut être facturable ; archiver statut, modèle, consommation et heure sans secret. Distinguer authentification 401/403, quota 429, indisponibilité transitoire et réussite. Si pas de clé ou quota : arrêter les appels, poursuivre hors API. |
| 2 — pipeline | Créer `soria-ai-design` séparé du CI/CD SORIA existant, agent isolé sans secrets de déploiement ; interface de tâches paramétrée, adaptateur fournisseur, mock/dry-run sans clé, timeout, limites d'appels et de sortie, logs expurgés, archivage restreint. Pas de commande arbitraire issue du modèle ni de déclenchement production. Accès Jenkins API/GitHub limités au lot, pas de jeton admin. |
| 3 — Managed Agents | Évaluer Antigravity Managed Agents (Preview) et Interactions API : workspace sandbox, instructions/skills propres à SORIA, lecture/écriture de fichiers et outils autorisés, récupération des artefacts. Comparer à l'API simple et aux références Build D04/D05 sur une petite tâche synthétique ; mesurer qualité, format, limites, coût potentiel, disponibilité Free Tier et confidentialité. Pas de service payant ni d'agent autonome sur infra réelle. |
| 4 — contexte | Brief versionné par lot, SHA de référence, règles/gabarit apprenant, sources exactes, critères ; compartiment formateur séparé, transmission externe conditionnée aux règles de confidentialité et conditions Google. GitHub reste la source de vérité. Contrôle de modification des seuls fichiers autorisés, dépendances et chemins, validation sur environnement sans secrets. |
| 5 — cycle complet | Générer/relire support apprenant et conducteur privé, lint/build/tests, accessibilité et rendu visuel, contrôle pédagogique et technique, diagnostic borné des échecs, rapport et ZIP/patch portable + manifeste SHA. Les tests de TP réels restent distincts et exigent autorisation. Revue humaine avant merge dans dev/staging ; aucune publication automatique sur main. Vérifier également l'export/reprise Build et le repli ChatGPT/local. |

Documenter les limites RPM/TPM/RPD par projet et modèle ; une nouvelle clé du même projet ne rétablit pas les quotas. Ne pas chercher à les contourner, ne pas multiplier les retries 429. Aucun engagement de dépense : si une fonction impose la facturation, suspendre et demander décision. Documentation officielle : [clés Gemini](https://aistudio.google.com/docs/api-key), [quotas](https://aistudio.google.com/docs/rate-limits), [Managed Agents / démarrage](https://aistudio.google.com/docs/get-started), [Jenkins Credentials](https://www.jenkins.io/doc/book/security/credentials/), [Jenkins Remote API](https://www.jenkins.io/doc/book/using/remote-access-api/).

Les étapes sont approuvées comme programme de travail, non comme résultats acquis. Au 17/12 le formateur rapporte la création de la clé, non vérifiée ; aucun pipeline ni test API/agent effectué. Préparer le coffre Jenkins et le mode à blanc. Aucun appel potentiellement facturable avant accord de plafond. Ne pas attendre indéfiniment le quota pour reprendre le contenu.

## Backlog IA dans SORIA

Orientations approuvées pour étude, distinctes de l'atelier de développement. Aucun déploiement ni engagement de coût approuvé. Le site existant reste autonome et public/gratuit ; protection des accès IA à étudier sans dégrader le parcours statique.

| Ordre | Fonction | Intérêt et garde |
|---|---|---|
| 1 (MVP à étudier) | Assistant pédagogique contextualisé | Sources de la leçon validée (RAG, citations vérifiables), pas de réponse inventée ni de blocage si IA indisponible. |
| 2 | Assistance au dépannage TP | Erreurs fournies explicitement et expurgées, démarche sûre, pas d'exécution directe sur VM, Docker, SSH, Jenkins ou Kubernetes ; kit formateur distinct. |
| 3 | Évaluation adaptative | Questions et feedback selon progression, résultats IA vérifiés, pas d'évaluation certificative automatique. |
| Plus tard | Simulateurs intelligents | Explications et états simulés, jamais une preuve VM ; garder interfaces existantes. |
| Plus tard | Assistance vocale | Consentement et contrôle du micro ; texte toujours possible. |
| Plus tard | Tableau de bord formateur | Données minimales, accès restreint, anonymisation/agrégation et conformité ; pas de collecte implicite. |

Avant tout pilote runtime : autorisation distincte, vérifier architecture Academy-local (Astro, API FastAPI/Keycloak existants, K3s conçu), authentification et contrôle d'âge/eligibilité selon conditions Gemini, données et coûts/quota, stockage, sécurisation des clés côté serveur et protection contre injections ; CI/staging sur branche ciblée, consentement et plan de repli. Utiliser uniquement une offre et un mode de service conformes pour les utilisateurs européens ; consulter [conditions Gemini](https://ai.google.dev/gemini-api/terms). Aucune migration automatique Cloud Run/Firebase ni substitution du backend.
