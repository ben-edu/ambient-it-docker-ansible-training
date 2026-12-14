# Support participant — référentiel actif
14/12/2026. Le support apprenant est le parcours web Matières de SORIA Académie, autonome pour les TP. Simulations facultatives, réutilisables à travers sections. PDF autonome distinct : non décidé et non produit. Les versions antérieures et le découpage historique sont disponibles dans https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/5b770c98380b528cb5744bdf4a6785131bd0d4a5/docs/pedagogy/SUPPORT_PARTICIPANT.md.

## Ordre de réalisation et réutilisation transversale — décision du 14/12/2026
1. Achever le support apprenant sur SORIA Académie (Matières), section par section, avec les modèles/simulations utiles, leurs liens et leurs retours contextuels. Le formateur relit chaque section ; ne pas passer à la suivante sans accord. Les tests de syntaxe, build, navigateur et staging accompagnent chaque lot.
2. Après l'ensemble du parcours apprenant, le formateur réalise les TP réels sur VM propre et fournit les preuves, versions, incidents et durées ; corriger le cours et ses fichiers si nécessaire. Les preuves existantes de recette partielle sont conservées ; une simulation ou un build web ne constitue pas un TP validé.
3. Seulement après cette recette, construire les supports vocaux privés du formateur, section par section : discours français naturel, transitions, minutage, APP/VM/VÉRIFIER/PREP, explications et diagnostics. Ne pas produire de nouveau conducteur oral avant cette phase.
4. Un modèle est une ressource visuelle réutilisable, non la propriété d'une leçon. Une section peut n'avoir aucun modèle, en appeler plusieurs ou réutiliser un modèle déjà présenté. Lien contextuel vers la vue/phase/composant utile, au moment pédagogique pertinent ; retour à la leçon et à l'ancre appelantes. Utiliser une liste explicite de destinations internes sûres, sans redirection arbitraire. Ne pas dupliquer un simulateur pour une simple révision.
5. Pour le futur conducteur oral, définir pour chaque occurrence l'objectif, la vue et les composants à commenter, les actions à montrer, la durée et les parties à différer vers d'autres sections ; ne pas expliquer tout un modèle à chaque utilisation. Documenter la matrice section → modèle → vue → retour → périmètre oral au fil des travaux. La simulation reste facultative pour l'exécution du TP.
6. Publication web en staging uniquement pendant la conception ; préserver les routes/lessonId, les sources historiques et les autres cours. Production sur main uniquement après audit strict du delta (anciens modèles exclus/remplacés) et autorisation explicite.

## Repères de couverture (évolutifs, non bijectifs)
| Ressource | Phénomènes | Statut |
|---|---|---|
| Modèle 01 | Architecture Docker, runtime, Nginx et HTTP | Approuvé visuellement |
| Modèle 02 | Images/couches, construction/cache, registre, multi-stage | Refondu sur dev, recette à confirmer |
| Modèle 03 | Persistance, volumes, bind, NFS | Ancienne prévisualisation à refondre |
| Modèle 04 | Réseaux et HAProxy | Ancienne prévisualisation à refondre |
| Modèle 05 | Compose et orchestration | Ancienne prévisualisation à refondre |
| Modèle 06 | Architecture Ansible et inventaires | Ancienne prévisualisation à refondre |
| Suite | Playbooks, facts, Vault, erreurs, automatisation Docker | Selon utilité pédagogique |
Cette table est un inventaire de ressources, pas un nombre imposé. Contrats et preuves dans SECTION_XX et ROADMAP ; aucune nouvelle affirmation de recette.
## Matrice des occurrences (à enrichir)
| Section / leçon | Modèle | Vue / périmètre pédagogique | Retour |
|---|---|---|---|
| 01 Introduction | Aucun | Images fixes | — |
| 02 Installation | 01 | Demande, image, runtime, HTTP | installation #apres-simulation |
| 03 Conteneur | 01 | Noyau partagé/runtime uniquement, rappel | conteneur #apres-modele-01 |
| 03 Conteneur | 02 | Couches et écritures isolées | conteneur #apres-couches |
| 03 Images | 02 | B · Construction/cache ; observer FROM, RUN, COPY, CMD et cache, sans reprendre les couches | images #apres-construction |
| 03 Images | 02 | C · Registry ; tag, blobs, manifeste et pull | images #apres-registre |
| 03 Images | 02 | D · Multi-stage ; compiler puis sélectionner le binaire, comparaison | images #apres-multi |
Ces occurrences sont implémentées dans SORIA dev 68018b1f ; CI/Jenkins/staging et relecture à confirmer. Le futur support vocal précise les clics et le périmètre oral à chaque occurrence, pas une lecture intégrale.
