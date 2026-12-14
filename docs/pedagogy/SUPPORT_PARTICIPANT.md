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
| Modèle 03 | Persistance, volumes, bind, NFS | Refondue sur dev, recette à confirmer |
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

14/12/2026 — le formateur autorise la poursuite après audit dev/main ; ne pas assimiler cette autorisation à une approbation visuelle explicite du modèle 02. Section 04 refondue dans SORIA dev 8df856f2b1a2574ec6085b43b3407d41f175eab1 (parent 68018b1f vert), 15 fichiers vérifiés, main 8488dd70 identique. Nouvelle leçon docker/04-stockage : couche inscriptible, volume nommé A/B, RO, retrait refusé et recréation, bind Nginx 8081 avec dossier hôte et variante RW/UID-GID, NFSv4.2 sur une VM, deux volumes local distincts, réseau conteneur none, UID/GID1000, volume-nocopy, export loopback, RO/root_squash et persistance après retrait/recréation. Préparation NFS système séparée, paramètres Ubuntu dépliables, contrat de capacités ; aucun autre profil déclaré testé. Sources SECTION_04, MONO_VM_VALIDATION, modèle 03 V1 exact sur site (ancienne topologie), preuves V2/V3 documentées ; fichiers privés V3 et archive V2 exacte non repris. Recette réelle NFS 6.1–6.8 antérieure conservée, aucun nouveau TP ni procédure regroupée à froid exécutés ; durée 95 min estimée, testedWith vide. Modèle 03 refondu en quatre vues et 26 phases, diagramme/inspecteur, états et animations, D mono-VM corrigé, erreurs virtuelles ; ancien code conservé. Modèle 02 réutilisé uniquement pour rappel couches, retour #apres-rappel-couches ; quatre vues modèle 03 layer/volume/bind/nfs et retours #apres-layer/volume/bind/nfs. Tous CTA preview seulement, garde 02–06 et gel main maintenus. Tests historiques, nouveaux états, build, publication, navigateur et mobile ajoutés ; Actions 49327202195, 49327202174, 49327202205 en cours, Jenkins non confirmé à première lecture. Prochaine action : relever résultats exacts, recette staging et relecture formateur avant section 05. Aucun support vocal ni changement infra.

| Section / leçon | Modèle | Vue / périmètre oral | Retour |
|---|---|---|---|
| 04 Stockage | 02 | A · rappel des couches et écritures isolées uniquement | #apres-rappel-couches |
| 04 Stockage | 03 | A · stop/start/rm et couche inscriptible | #apres-layer |
| 04 Stockage | 03 | B · partage volume, RO, retrait et recréation | #apres-volume |
| 04 Stockage | 03 | C · dossier hôte, Nginx, RO/RW | #apres-bind |
| 04 Stockage | 03 | D · NFS mono-VM, montage, protections et persistance | #apres-nfs |
