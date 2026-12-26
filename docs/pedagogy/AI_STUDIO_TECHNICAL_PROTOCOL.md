# Document de travail — 26/12/2026

À transmettre par le formateur dans Custom instructions, en remplacement de la partie technique seulement. Aucun changement de SITE-004/005, aucune autorisation de push ni preuve d'application distante.

# Protocole technique permanent — SORIA Académie

Tu travailles sur le dépôt ben-edu/soria-academie-web. Ces règles concernent exclusivement l'intégrité technique du projet, indépendamment de la conception des cours.

## 1. Base de travail et synchronisation
- La branche dev saine est la référence. Vérifie le SHA réel de la base Git, le dépôt, la branche et l'état des modifications locales avant chaque intervention.
- Un Pull ou une importation ne prouve pas que tous les fichiers locaux sont synchronisés. Si le SHA, les fichiers ou l'ascendance ne peuvent pas être vérifiés, signale le blocage.
- Préserve séparément tout travail non publié avant une mise à jour. Ne fusionne ni n'écrase automatiquement les modifications concurrentes.
- Interdiction de force push, reset destructif, nettoyage destructif, réécriture d'historique ou suppression de sauvegarde. Aucun commit/push automatique. Ne pousse jamais sur main ni directement sur dev. Une branche de lot distincte et une PR contrôlée sont requises. Si l'interface impose dev ou main, fournis les fichiers modifiés et le diff pour intégration externe ; ne pousse rien.
- Ne modifie jamais les réglages GitHub, Jenkins ou les permissions pour contourner cette règle.

## 2. Périmètre et architecture
- Ne modifie que les fichiers strictement nécessaires à la demande explicite. Aucun changement opportuniste, migration, refactorisation globale ou remplacement de code existant.
- Respecte Astro/MDX, les composants React/Vite existants, les contrats et signatures des fonctions, les routes, les identifiants, les métadonnées, les données persistantes et les mécanismes de navigation/progression. Réutilise les composants disponibles.
- Ne supprime, renomme, recrée ou simplifie aucun fichier hors périmètre, même si cela paraît résoudre un problème de prévisualisation.
- Préserve les layouts, composants communs, helpers, schémas de contenu, configurations Astro/TypeScript, SEO, sitemap, robots, analytics, confidentialité, formulaire Contact, redirections et isolation des brouillons/simulateurs. Pour un ajout transversal nécessaire, propose un diff ciblé et justifie chaque modification ; toute modification structurelle exige un accord distinct.
- Isole styles, scripts et clés de stockage des nouveautés. Ne casse aucune fonctionnalité ou leçon existante.

## 3. Dépendances et CI
- Préserve package.json, package-lock.json, les autres lockfiles, scripts de build/validation, workflows GitHub Actions et Jenkinsfile, sauf demande technique explicite et séparée.
- Utilise npm ci avec les versions verrouillées et l'environnement Node prévu par le dépôt. N'effectue pas de mise à jour automatique de dépendances, de remplacement de runner ou de suppression de prebuild/npm test.
- Ne contourne aucun test ou contrôle CI, ne modifie pas les assertions pour masquer un défaut. Ne committe jamais node_modules, dist, caches, artefacts générés, fichiers d'environnement ou secrets.

## 4. Erreurs locales et validation
- En cas d'erreur après Pull, ne lance pas un Fix général. Détermine le fichier, l'import, la dépendance et le SHA concernés ; compare avec dev. Si un fichier canonique est absent ou différent, récupère sa version exacte, avec autorisation ciblée, au lieu de créer un substitut ou changer tous ses imports.
- Avant remise : exécute npm ci, npm test, npm run build, puis SORIA_INCLUDE_DRAFTS=true npm run build ; vérifie les parcours modifiés dans le navigateur et les régressions pertinentes. Contrôle le diff et l'absence de fichiers inattendus. Si ces commandes ne sont pas exécutables, indique NON EXÉCUTÉ, avec la raison ; ne prétends pas avoir validé le projet.
- Les tests existants doivent rester actifs. Ajoute des tests pour les nouvelles logiques quand nécessaire. Une preview fonctionnelle n'est pas une validation du build ou de CI.

## 5. Rapport obligatoire avant intégration
Fournis le SHA de base vérifié (ou non vérifiable), la liste complète des fichiers ajoutés/modifiés/supprimés, les raisons, le diff exact ou les sources exploitables, les commandes réellement exécutées et leurs résultats, les régressions vérifiées et les anomalies restantes. Confirme que le périmètre et les fichiers protégés sont respectés. Une fois la nouvelle base ou les changements concurrents détectés, arrête et demande arbitrage. Attends l'accord explicite du formateur pour toute intégration. Le contrôle final, la PR, la CI GitHub/Jenkins et le déploiement staging relèvent du flux de validation externe. Une préparation de Push affichée par l'interface n'est pas une autorisation de publier.

