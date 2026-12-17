# Gabarit de référence — support apprenant SORIA (PED-010)

**Décision du formateur, 16/12/2026 :** l'export Google AI Studio du cours Docker (4/8) Images est approuvé comme référence visuelle **et pédagogique** pour tous les futurs supports apprenants du projet Ambient IT — Docker & Ansible. L'ancien gabarit (réseaux / Compose, paires imposées, Justify) devient historique et n'est plus la norme de conception. Cette décision ne valide pas les preuves TP et ne modifie pas le gabarit privé du conducteur. PED-011 : priorité D05→D08, puis refonte des anciennes leçons D01–D03 conservée au backlog, sur instruction, une à une ; aucune migration de masse.

**PED-013 (16/12/2026) :** conserver le schéma Build Context actuel et le gabarit D04 déjà approuvé ; aucune retouche immédiate. Justify des paragraphes D04 seulement au backlog du dernier lot de finition graphique (non prioritaire), pas de nouvelle norme systématique.

**PED-017 (17/12/2026) :** D04/D05 sont des références de qualité et non des dispositions imposées. Utiliser l'approche scénarisée du D05 approuvé, selon la rectification du formateur du 17/12, lorsqu'elle aide à comprendre un besoin (source intégrée D05 à relire avant usage). Introduire les notions au moment utile et expliciter brièvement en fin de chaque petite séquence le résultat et l'objectif atteint, sans imposer de rubrique répétitive. Liberté des compositions, visualisations et interactions dans l'identité SORIA ; conserver les exigences de contenu, sécurité, accessibilité et intégration. Les exemples graphiques ci-dessous ne fixent ni le nombre ni la disposition des composants.

## Référence concrète à relire avant conception

- [Cours Docker 04](https://staging.soria-academie.fr/cours/conteneurs-docker/03-images/) : modèle apprenant publié et contrôlé sur staging (PR #98, Jenkins dev #407) ; rendu conforme au modèle Google confirmé par le formateur le 16/12/2026.
- Source intégrée exacte : [composants et données du D04](https://github.com/ben-edu/soria-academie-web/tree/68c1f80953e893a4a8bb68366cc67dc2fe34a0c0/learning-templates/docker04). L'export reçu (50 entrées ZIP, SHA256 `3df9fb05829dfc04f5fae8b960db4b179bbf9b813f9aa2160f37540d65f79a24`) demeure la référence d'origine ; le code intégré en est la version exploitable dans Astro.
- Les composants de prévisualisation qui imitent l'en-tête ou le pied de page ne sont pas importés. Le cadre hôte, la navigation et la progression globale SORIA sont conservés.
- Se reporter à [PROJECT_RULES](../../PROJECT_RULES.md), [architecture](LEARNING_ARCHITECTURE_REDESIGN.md) et [matrice](SUPPORT_PARTICIPANT.md). Les contenus, la sécurité, les IDs, les liens de simulateurs, les preuves réelles, les tests et la publication restent régis par ces autorités.

## Ce qui fait la qualité du modèle

| Élément du gabarit | Contrat de conception |
|---|---|
| Hiérarchie éditoriale | Commencer par une situation concrète et le besoin, avant la méthode. Titres Fraunces lisibles, corps Outfit, code JetBrains Mono ; palette SORIA (forest, deep forest, crème, tons terre et berry pour les alertes). |
| Progression | Sections regroupées par objectif utile, résumé court, puis manipulation et observation. Explications situées au bon moment ; pas de longue théorie préalable, ni de répétition forcée de cinq rubriques. Support autonome et utilisable oralement. |
| Mise en page | Flux principal généreux et rail de navigation/progression à droite sur grand écran ; plan compact sur mobile. Étapes validables par l'apprenant, état local réinitialisable, distinct de la progression globale et de la recette VM. La largeur et les colonnes suivent le contenu : employer les grilles, cartes, lignes ou panneaux du modèle sans imposer leur nombre. |
| Blocs de TP | Terminal brun foncé, nom/action et copie ; fichier clair, nom/chemin, lignes et gestes d'édition Nano ; sortie attendue clairement illustrative, séparée des commandes. Copie exacte sans prompts, numéros de ligne ou texte annexe. Code long : défilement local. Tous les contrôles/précautions utiles avant action. |
| Mécanismes interactifs | Inspecteur de lignes, choix de scénario et état observé, segmentation d'une référence, comparaison de mesures réellement saisies. Concevoir des interactions adaptées au concept de la nouvelle leçon, pas des copies littérales Docker ; toute simulation annoncée comme telle, pas de fausse exécution. |
| Évaluation | Questions à choix explicites, réponse et explication immédiates, score et réinitialisation. Adapter les questions aux compétences réelles ; conserver les diagnostics et compléments repliables lorsque nécessaires. |
| Visuels | Schémas ciblés, sans recopier l'architecture générale déjà disponible. Liens courts au simulateur existant lorsqu'utiles, retours contextuels inchangés. Aucun graphisme purement décoratif ni jargon non expliqué. |
| Accessibilité | Responsive 1440/1280/1024/820/390/320 px ; absence de débordement page, contrastes, boutons clairs, focus clavier, états visibles, reduced motion. Préserver la lecture statique et les vrais littéraux des fichiers/commandes. |

## Intégration et revalidation

Le D04 isolé sert de base technique : sources TypeScript/React et données TP dans `learning-templates/docker04`, HTML pré-rendu et hydratation locale, CSS généré et limité au support. Dépendances verrouillées par le lockfile ; aucune API IA, Firebase, stockage serveur ou secret. Réutiliser les primitives génériques, mais maintenir séparés les données, illustrations et états propres à chaque leçon. Si une autre technique conserve toute la fidélité visuelle et fonctionnelle, la proposer sans décision silencieuse. Préserver le site Astro et éviter l'ajout de styles globaux.

Pour chaque nouvelle leçon ou refonte autorisée : lire le cours de référence et ses composants, tracer le catalogue et les exigences du TP, concevoir la progression selon ce gabarit, tester les interactions et la copie des littéraux, vérifier navigation, largeur, CI et staging exact, obtenir le retour du formateur. Aucun résultat de quiz, marque de progression locale, simulation, test navigateur ou appréciation graphique ne remplace la recette Docker/Ansible en VM et la durée réellement relevée.

Le gabarit est approuvé par le formateur à partir de l'export. Le déploiement, la non-régression et la recette sont des étapes distinctes. Ni publication production ni refonte immédiate des pages antérieures ne sont autorisées par cette décision seule.
