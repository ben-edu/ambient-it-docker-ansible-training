# Lot de récupération — 26/12/2026

Deux demandes successives à transmettre par le formateur, après le protocole permanent. Le second prompt reste bloqué tant que le diagnostic n'a pas été vérifié. Aucun push autorisé.

# Diagnostic et réparation ciblée du Pull — sans synchronisation distante

Le projet vient de recevoir un Pull de dev. La preview Astro affiche FailedToLoadModuleSSR : Could not import ../layouts/Layout.astro dans src/pages/index.astro:3:20. L'interface signale quatre erreurs et propose Fix. Dix fichiers (les sept nouvelles sources des ateliers, BaseLayout.astro, LessonLayout.astro et src/pages/projet/index.astro) portent une croix.

GitHub a été vérifié indépendamment : dev = 4de69e35e11a435ab7fa35a9ab68da4bdd2e41f8. Les deux layouts canoniques s'y trouvent :
- src/layouts/Layout.astro, blob e3c9e28275bc7f4df48398ee2abdf0afd36ed491
- src/layouts/Lesson.astro, blob 316621dd9511fce3f58773bc23a607d13d3109b9

L'import ../layouts/Layout.astro est correct dans src/pages/index.astro. Les dix fichiers à croix sont absents de ce dev mais conservés dans la sauvegarde backup/dev-ai-studio-2026-12-25-19ca9f5 (19ca9f553eb9608dd3fb9b15d31d1e5e8f2acc89). La croix ne constitue pas à elle seule une preuve d'erreur de compilation.

1. Préserve intégralement les trois travaux récents déjà présents dans ton environnement ; ne les efface pas et ne lance pas de nouveau Pull avant inventaire. Ne valide aucun Push préparé.
2. Vérifie sans modifier le code : dépôt et SHA importés, état du diff local, présence/casse/contenu des deux layouts canoniques, imports directs et dépendances, quatre erreurs exactes, sens des croix si l'interface le permet. Identifie les changements apparus sans demande. Vérifie aussi si le projet est réellement sur le SHA sain et si d'autres fichiers canoniques manquent.
3. Seulement si l'un des deux layouts est effectivement absent ou altéré et que tu peux récupérer le contenu original exact au SHA indiqué, restaure localement ce fichier à l'identique, sans changer l'import ni les composants qu'il utilise. Ne recrée aucun layout approximatif, n'utilise ni BaseLayout.astro ni LessonLayout.astro pour remplacer les layouts canoniques. Ne touche à aucun autre fichier. Si une autre cause apparaît ou si la source exacte est inaccessible, arrête-toi et explique.
4. Redémarre la preview seulement si possible sans réécriture du projet. Donne le résultat réel, la liste complète des erreurs restantes et le diff. Dis si les trois travaux sont toujours récupérables.

Ne lance aucun Fix global, migration ou modification de package/CI. Ne supprime rien. Ne committe et ne pousse rien. Attends mon instruction après ce diagnostic.

---

# Réintégration contrôlée des trois travaux récents

À exécuter uniquement après vérification de la base saine et validation du diagnostic. Respecte le protocole technique permanent. Base de référence : dev 4de69e35e11a435ab7fa35a9ab68da4bdd2e41f8 (vérifier si dev a avancé). Les travaux précédents sont conservés dans l'environnement AI Studio et dans le commit 19ca9f553eb9608dd3fb9b15d31d1e5e8f2acc89, branche backup/dev-ai-studio-2026-12-25-19ca9f5. C'est une source de récupération sélective, jamais une base à restaurer intégralement. Reprendre le travail existant plutôt que reconstruire de zéro.

## Lot 1 — Passerelle Monolithe, microservices & principes 12-Factor
Réintègre le module indépendant : comparaison CloudShop monolithe/microservices, contrats HTTP, erreur partielle, 12 facteurs filtrables, SVG et quiz. Réutilise les sources :
- src/components/MonolithMicroservicesWorkshop.astro
- src/content/lessons/docker-bridge-monolithe-microservices-12-factor.mdx
- src/lib/monolith12FactorData.ts et src/lib/monolith12FactorData.test.ts

Conserve lessonId docker/monolithe-microservices-12-factor, slug monolithe-microservices-12-factor, chemin canonique /cours/conteneurs-docker/monolithe-microservices-12-factor/, association aux matières conteneurs-docker et orchestration-kubernetes et formation devops-cloud-native. Garde le module hors numérotation, compteurs, durée et progression des parcours numérotés (8 Docker et 13 Kubernetes incluant 0/12). Utilise les métadonnées existantes ; une classification Passerelle est possible si compatible avec le routeur et les helpers. Évite de modifier le schéma. Relie le module aux deux pages matières et aux deux syllabus par des ajouts ciblés, sans doublon, sans réécriture des modèles ni perte du SEO ou de la navigation. Vérifie la route canonique, les liens et la disponibilité publique prévue.

## Lot 2 — Kubernetes (1/12), Exécuter, vérifier et observer un conteneur (CloudShop)
Réintègre l'atelier existant avec rail de progression, SVG, validations étape par étape, chaîne OCI (CLI, dockerd/kubelet, containerd, runc, noyau Linux), image/conteneur et pull/run/start, CloudShop et Up ≠ prêt, logs et exec en observation, stop/start, quiz quatre questions et liens vers simulateurs Docker et cycle de vie Kubernetes. Ne répète pas l'installation Docker.
- src/components/KubernetesLesson01Workshop.astro
- src/lib/kubernetesLesson01Data.ts et src/lib/kubernetesLesson01Data.test.ts
- Mise à jour ciblée de src/content/lessons/projet-phase-5-1-namespace-premier-pod.mdx, en conservant slug, lessonId projet/phase-5-1-namespace-premier-pod, module 5.1, order 501 et routes existantes.

Point de continuité à traiter avant intégration : la leçon Kubernetes 2/12 actuelle commence par kubectl delete pod demo-pod, dans le namespace lab-soria. L'ancien K1 fournissait ce prérequis, le nouvel atelier ne le garantit pas. Propose un raccord minimal vérifiable reprenant le prérequis réel de K1 ; ne refonds pas K2 sans autorisation et signale tout arbitrage restant.

Ne recopie pas l'ancien correctif du DockerStepRail : dans dev la signature correcte de toggleStepId est (validIds, current, targetId). L'appel existant toggleStepId(validIds, completedIds, id) est cohérent. Ne change ni signature ni stockage pour réappliquer le correctif historique. Reproduis le problème avant toute correction et vérifie qu'un clic ne change qu'une étape, que le retrait et la persistance fonctionnent. Si une anomalie réelle existe, présente séparément un patch ciblé et son test.

## Lot 3 — Kubernetes (0/12), Pourquoi Kubernetes ?
Conserve la version saine de src/content/lessons/projet-phase-5-0-introduction-pourquoi-kubernetes.mdx : texte, sections, métadonnées stables, diagrammes, interactions et liens. Ajoute uniquement le lien vers la Passerelle, les deux cartes simulateur (cycle de vie Pod et métriques/HPA) et le passage vers la leçon 1. Réutilise, si nécessaire, les ajouts isolés de src/components/KubernetesIntroEnhancements.astro. N'écrase pas la leçon par la copie de sauvegarde : elle supprimait des sections existantes.
Routes à vérifier : /simulateurs/kubernetes-cycle-de-vie/, /simulateurs/kubernetes-metriques/, /simulateurs/docker-installation-architecture/ et les routes canoniques existantes des leçons.

## Intégration et vérification
Ne réintroduis pas BaseLayout.astro, LessonLayout.astro ou src/pages/projet/index.astro issus de la sauvegarde. Conserve Layout.astro et Lesson.astro actuels. Aucun changement d'Ansible A01–A08, autres cours, formulaire Contact, dépendances, build, CI, layouts, contrats partagés ou publication. Les pages matières/syllabus peuvent recevoir les ajouts minimaux nécessaires à la Passerelle. Ne recopie aucun fichier partagé intégralement depuis l'ancienne branche.
Exécute les contrôles du protocole, vérifie les trois supports, la navigation, les simulateurs, les comptes 8 et 13, l'unicité de la Passerelle, la progression et les routes existantes ; vérifie aussi l'isolation des huit brouillons Ansible. Les 72 tests unitaires existants doivent rester présents, et les nouveaux tests doivent être exécutés. Pour chaque lot, indique le diff, les fichiers concernés et les résultats réellement constatés. Fournis un diff complet basé sur dev et les sources utiles pour revue. Arrête-toi avant toute synchronisation GitHub. Si une différence de base ou une impossibilité de contrôle est constatée, ne pousse rien.

