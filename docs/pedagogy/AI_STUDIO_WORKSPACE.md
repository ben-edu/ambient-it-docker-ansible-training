# Atelier permanent SORIA — conception assistée (PED-014)

Décision formateur du 17/12/2026. Atelier auxiliaire du projet Ambient IT — Docker & Ansible, pas un projet produit indépendant. Autorité : [PROJECT_RULES](../../PROJECT_RULES.md) ; reprise : [HANDOFF](../../HANDOFF.md) ; jalons : [ROADMAP](../../ROADMAP.md).

## Mission et non-dépendance

Réutiliser les références approuvées et réduire la préparation répétitive des dossiers de conception. Google AI Studio Build est une voie proposée, non exclusive : ChatGPT, IDE, scripts et développement direct demeurent équivalents. Le contenu apprenant et les conducteurs restent modifiables sans accès à Gemini. Un quota épuisé ne suspend pas la fabrication de contenu. Aucun paiement, abonnement, clé ou appel IA runtime nécessaire au travail de référence. Les fonctionnalités de l'atelier ne sont pas un nouveau service SORIA public : pas de publication, d'accès participant ni de déploiement.

## Sources et compartiments

| Élément | Source exacte / traitement |
|---|---|
| D04 référence apprenant | Source intégrée [docker04](https://github.com/ben-edu/soria-academie-web/tree/d965bf78fa827502f12d0a32c12ec43ed32ef8e3/learning-templates/docker04) et [page](https://staging.soria-academie.fr/cours/conteneurs-docker/03-images/) ; modèle de fond/forme PED-010 ; conserver sans réécriture. |
| D05 référence apprenant | Source intégrée [docker05](https://github.com/ben-edu/soria-academie-web/tree/d965bf78fa827502f12d0a32c12ec43ed32ef8e3/learning-templates/docker05) et [page](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/) ; D05 déclaré terminé, R03/R08 préservés. |
| Préparation / règles | [Gabarit apprenant](GABARIT_SUPPORT_APPRENANT.md), [architecture](LEARNING_ARCHITECTURE_REDESIGN.md), [matrice](SUPPORT_PARTICIPANT.md), [catalogue](../requirements/CATALOGUE.md), [revue](REVUE_INTERMEDIAIRE.md), [contrat oral](SCRIPT_FORMATEUR_RULES.md), autorités actuelles. |
| Conducteurs | D02 V1 gabarit approuvé, D03 V2 référence privée ; D04 V1 antérieure obsolète pour le rendu approuvé, conducteur final à récupérer si existant ; D05 approuvé déclaré, fichier exact à récupérer. Ne pas inventer ni réécrire les versions privées manquantes. |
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
- Google AI Studio : écran de connexion observé ; projet privé non encore créé/importé. Demander connexion formateur, puis vérifier présence des références et export, ne pas lier dev/main ni partager. Les scripts finaux D04/D05 sont attendus. Aucun développement d'une leçon nouvelle ni modification de la VM/site.

## Acceptation de la mise en place

- [ ] Références D04 et D05 réellement importées dans l'atelier privé et comparables aux versions approuvées.
- [ ] Contrats et manifeste avec SHA, liens et statuts ; sources à actualiser avant génération.
- [ ] Gabarit oral D02 et D03 V2 accessibles en privé ; intégrer D04/D05 privés uniquement après récupération des versions exactes, consigner les références manquantes.
- [ ] Vérifier que les fichiers privés ne sont ni publiés ni inclus dans un export apprenant, aucun secret ni runtime IA.
- [ ] Export/reprise de la base testés indépendamment de Google ; aucun changement dev/main et aucune leçon D06 créée avant instruction.
- [ ] Formateur confirme le projet privé et son usage ; finaliser l'import manquant, puis reprendre la validation du kit VM.

Documentation officielle produit : [Google AI Studio Build](https://ai.google.dev/gemini-api/docs/aistudio-build-mode). Les capacités précises, quotas et modalités d'import/export sont à vérifier au moment de l'usage.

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
