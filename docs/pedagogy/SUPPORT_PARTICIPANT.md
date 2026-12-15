# Support participant — référentiel actif
15/12/2026. Le support apprenant est le parcours web Matières de SORIA Académie, autonome pour les TP. Simulations facultatives, réutilisables à travers sections. PDF autonome distinct : non décidé et non produit. Les versions antérieures et le découpage historique sont disponibles dans https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/5b770c98380b528cb5744bdf4a6785131bd0d4a5/docs/pedagogy/SUPPORT_PARTICIPANT.md.

## Ordre de réalisation et réutilisation transversale — décision du 14/12/2026
1. Achever le support apprenant sur SORIA Académie (Matières), section par section, avec les modèles/simulations utiles, leurs liens et leurs retours contextuels. Le formateur relit chaque section ; ne pas passer à la suivante sans accord. Les tests de syntaxe, build, navigateur et staging accompagnent chaque lot.
2. Après l'ensemble du parcours apprenant, le formateur réalise les TP réels sur VM propre et fournit les preuves, versions, incidents et durées ; corriger le cours et ses fichiers si nécessaire. Les preuves existantes de recette partielle sont conservées ; une simulation ou un build web ne constitue pas un TP validé.
3. Seulement après cette recette, construire les supports vocaux privés du formateur, section par section : discours français naturel, transitions, minutage, APP/VM/VÉRIFIER/PREP, explications et diagnostics. Ne pas produire de nouveau conducteur oral avant cette phase.
4. Un modèle est une ressource visuelle réutilisable, non la propriété d'une leçon. Une section peut n'avoir aucun modèle, en appeler plusieurs ou réutiliser un modèle déjà présenté. Lien contextuel vers la vue/phase/composant utile, au moment pédagogique pertinent ; retour à la leçon et à l'ancre appelantes. Utiliser une liste explicite de destinations internes sûres, sans redirection arbitraire. Ne pas dupliquer un simulateur pour une simple révision.
5. Pour le futur conducteur oral, définir pour chaque occurrence l'objectif, la vue et les composants à commenter, les actions à montrer, la durée et les parties à différer vers d'autres sections ; ne pas expliquer tout un modèle à chaque utilisation. Documenter la matrice section → modèle → vue → retour → périmètre oral au fil des travaux. La simulation reste facultative pour l'exécution du TP.
6. Publication web en staging uniquement pendant la conception ; préserver les routes/lessonId, les sources historiques et les autres cours. Production sur main uniquement après audit strict du delta (anciens modèles exclus/remplacés) et autorisation explicite.

## Matrice active — 15/12/2026
| Leçon Docker | Vue du modèle central (13 vues) | Retour |
|---|---|---|
| 1 Introduction | Aucun, schémas fixes | — |
| 2 Installation | architecture | #apres-simulation |
| 3 Conteneur | architecture noyau ; layers | #apres-modele-01 ; #apres-couches |
| 4 Images | build ; registry ; multi | #apres-construction ; #apres-registre ; #apres-multi |
| 5 Stockage | layers ; volume ; bind ; nfs | #apres-layer ; #apres-volume ; #apres-bind ; #apres-nfs |
| 6 Réseaux | drivers ; dns ; architecture HTTP ; haproxy | #apres-drivers ; #apres-dns ; #apres-ports ; #apres-haproxy |
| 7 Compose | haproxy ; compose ; compose-data | #apres-compose-rappel ; #apres-compose-projet ; #apres-compose-data |
| 8 Préparation production | Aucun nouveau modèle, réutilisation des acquis | — |
Les huit leçons sont approuvées en staging (dev febf9d09, #385). Modèle unique à /simulateurs/docker-installation-architecture/ ; extensions preview-only avant promotion. TP réels à effectuer.

## Suite IaC
Voir [IAC_ROADMAP.md](IAC_ROADMAP.md). Introduction commune HTML autonome (6 unités, 10 schémas fixes, 6 QCM, sans installation) livrée pour relecture ; aucun nouveau modèle. Matrice Ansible à construire après validation et audit du modèle 06 V2. Une matière Ansible/Terraform, source commune avec le Projet DevOps. Sélection catalogue à tracer et minutage à mesurer.

## Historique des livraisons — non prescriptif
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

## Architecture Docker unifiée — décision du 14/12/2026
Après lecture du catalogue, des sections 01–06, des sources modèles réseau/Compose et des cours existants, cible prévisionnelle : un modèle Docker central, à l'URL stable du modèle 01, plusieurs vues ciblées. Ce choix n'impose ni nombre de vues ni nombre définitif de modèles. Introduction sans simulation ; installation (Engine/runtime/HTTP) ; images (couches et cycle de vie, build/cache, registry, multi-stage) ; stockage (volume, bind, NFS) ; réseau (drivers, DNS, ports, HAProxy) ; Compose (services, état souhaité, cycle de vie et réutilisation réseau/stockage). Pour l'introduction à l'orchestration, réutiliser les deux modèles Kubernetes existants au besoin, sans les modifier ; comparaison Swarm/Kubernetes/OpenShift dans le cours, simulation supplémentaire seulement si nécessaire. Les vues réseau et Compose ne sont pas encore conçues dans ce lot. Ansible hors périmètre. Toute extension de modèle doit répondre à un besoin pédagogique, réutiliser les vues/composants existants, et ne jamais imposer un modèle par section. Un modèle à plusieurs vues n'est pas un scénario global continu : les états sont indépendants, pas d'exécution réelle.
Garde : les anciens modèles 02/03 restent sources historiques, retirés du chemin de build et du catalogue après intégration du PR. Leurs anciennes routes de preview ne seront plus servies. Préserver la vue architecture 01 approuvée ; seules les extensions non approuvées sont staging-only, y compris les données JS et les liens. Les modèles 04/05/06 anciens restent preview, non approuvés, jusqu'à décision et refonte. Main gelé, audit final et promotion explicite maintenus.

## Matrice active du modèle unifié (dev d28f1c81)
| Leçon | Vue du modèle Docker unique | Retour |
|---|---|---|
| Introduction | aucune | — |
| Installation | architecture | #apres-simulation |
| Conteneur | architecture · noyau/runtime | #apres-modele-01 |
| Conteneur | layers · écritures isolées | #apres-couches |
| Images | build | #apres-construction |
| Images | registry | #apres-registre |
| Images | multi | #apres-multi |
| Stockage | layers · stop/start/rm | #apres-layer |
| Stockage | volume | #apres-volume |
| Stockage | bind | #apres-bind |
| Stockage | nfs | #apres-nfs |
| Réseau / Compose | à déterminer dans le modèle central | à concevoir |
Cette matrice remplace le découpage 01/02/03 depuis l'intégration du PR ; les occurrences précédentes restent l'historique de dev. Le retour et le périmètre oral sont contextualisés.

14/12/2026 — PR #95 head 94000f2632850e7a18194b7305119f16728909cd : Repository validation 49334161458, BTS production publication QA 49334161354, Browser QA 49334161383 tous success ; Jenkins PR-95 #2 success. Fusion autorisée sur dev effectuée via PR #95, merge commit d28f1c81a5a1eb8ec2ba1696b3ca546a398f3802, arbre exact aa79989c5f8d0f618940cf547f26440afa5476e8 identique au head validé, aucun fichier différent. Main 8488dd703dad1b1055c9ea0fb24c3a8fa00008a9 inchangé. Modèle Docker central et matrice des vues désormais intégrés sur dev ; routes 02/03 retirées du build, sources historiques conservées, extensions staging-only. Contrôles du merge SHA et déploiement staging à confirmer, aucune promotion production, aucun nouveau TP ni support vocal. Prochaine action : relever Jenkins dev et SHA servi, relecture formateur, puis section 05 Networking/HAProxy en étendant le modèle central au besoin.

14/12/2026 — le formateur approuve explicitement le modèle Docker unifié (dev d28f1c81, arbre aa79989c, Jenkins dev #382 success, PR #95 trois Actions et Jenkins verts) et autorise section 05. Section 05 conçue sur SORIA dev 79496f0979b23425ec1f38fdec19d0582a9ddf00, 14 fichiers vérifiés, main 8488dd70 identique. Leçon docker/05-reseaux (~90 min estimées, testedWith vide) : bridge personnalisé/intégré, host/none conditionnels, interfaces/routes, DNS et isolation/reconnexion, EXPOSE et publication 127.0.0.1:8082, HAProxy 127.0.0.1:8083 devant deux Nginx RO, fichier haproxy.cfg exact repris des sources du modèle historique 04, validation -c, round robin, health checks, arrêts/restauration, nettoyage et conservation ~/docker-model04/a/index.html, b/index.html et haproxy.cfg pour Compose. Contrat Linux natif rootful de référence, adaptation autres profils non validée. Sources CATALOGUE, SECTION_05 et modèle historique 04 du site ; fichier privé formateur V2 non repris. Pas de nouveau TP réel ni validation de durée. Modèle unique étendu à 11 vues : drivers (5 phases), dns (6), haproxy (9), trajet HTTP réutilisé (architecture phase 6, port illustratif 8080 différent du TP 8082). Choix driver, bridge commun, disponibilité backends et nouvelle requête illustrée, port occupé, pas de garantie temporelle réelle. Modèle autonome 04 retiré du build et du catalogue, sources conservées ; liens de la leçon et retours allowlistés sur modèle central. Nouveaux contrôles d'états, navigateur et publication ; code et CSS 01 de production inchangés, extensions preview-only, 05/06 anciens encore preview. Aucun changement Kubernetes, infra, main ou oral. CI/Jenkins sur le nouveau SHA à relever ; relecture section 05 avant section 06 Compose.

| Leçon | Modèle unique 01 / vue | Retour |
|---|---|---|
| 05 Réseaux | drivers · namespaces et interfaces | #apres-drivers |
| 05 Réseaux | dns · bridge commun / isolation | #apres-dns |
| 05 Réseaux | architecture · étape 6, publication et HTTP seulement | #apres-ports |
| 05 Réseaux | haproxy · requêtes et checks | #apres-haproxy |

14/12/2026 — le formateur demande la suite après section 05, sans approbation visuelle distincte de celle-ci ; Jenkins dev #383 success sur 79496f09, aucune Action retournée lors du contrôle. Section 06 conçue sur SORIA dev 4bb268382ebdaac49e57491c37e20651c36c241d, 14 fichiers vérifiés, main 8488dd70 identique. Leçon docker/06-compose (~90 min estimées, testedWith vide) : réutilisation ~/docker-model04/a/index.html, b/index.html et haproxy.cfg ; deux YAML complets issus du modèle historique 05 (compose05, services net04-a/net04-b/proxy, réseau lb, port 8083 puis 8084 ; compose05-data, writer et data). Config, lancement des backends, validation HAProxy -c avec compose run --rm --no-deps, up, ps/logs, HTTP, stop/start et comparaison IDs, changement du port et up, down ; volume nommé et lecture après recréation, down -v destructif uniquement en variante. Comparaison Compose/Swarm/Kubernetes/OpenShift sans TP cluster ni promesse de reprise ; lien vers modèle Kubernetes existant, non modifié. Sources exactes : SECTION_06 et content.js/model.js historiques du site ; fichier formateur HTML privé non consulté. Deux vues nouvelles du modèle central (compose 8 phases, compose-data 6), HAProxy réutilisé avec retour contextualisé ; 13 vues au total, ancien modèle 05 retiré du build et catalogue, historique conservé. Ancien modèle Ansible 06 reste preview séparé. Tests état, navigateur, liens et isolation ajoutés ; résultats CI/Jenkins sur le nouveau SHA à relever. Aucun TP réel ni durée mesurée, aucun support vocal nouveau, aucune promotion production. Prochaine action : vérifier CI/Jenkins/staging, relecture finale du bloc Docker, puis conception Ansible conformément au référentiel ; recette réelle de l’ensemble et oral privé restent des phases ultérieures.

| Leçon | Modèle unique 01 / vue | Retour |
|---|---|---|
| 06 Compose | haproxy · rappel architecture manuelle | #apres-compose-rappel |
| 06 Compose | compose · déclaration et cycle de vie | #apres-compose-projet |
| 06 Compose | compose-data · down, recréation, down -v | #apres-compose-data |
| 06 Compose | modèle Kubernetes existant · comparaison conceptuelle, facultatif | navigation du modèle existant |

14/12/2026 — le formateur demande une revue complète de la matière Docker avant Ansible : retrait des anciens cours 1/9 à 9/9, reprise de leur format de titres et mise à jour des objectifs, notions, compétences, outils et cours. Jenkins dev #384 success sur 4bb26838 (pas de runs Actions retournés au contrôle). Diagnostic : fallback PHASE_TO_MATIERE[3] rattache neuf leçons Projet fil rouge, produisant 16 leçons avec les 7 nouvelles. Correction proposée PR #96 https://github.com/ben-edu/soria-academie-web/pull/96 head 94c198ec361cad13b9aea4f1fec0db1efd69c479, 18 fichiers, branche feature/docker-matiere-review. Sept leçons numérotées Docker (1/7) à (7/7) (format demandé, total réel), durée calculée 460 min non mesurée, slugs et lessonId préservés. Séparation du Projet : neuf anciennes leçons conservées, URL canonique /projet/phase-3-*, redirections statiques depuis /cours/conteneurs-docker/phase-3-*, sitemap et navigation ajustés. Aucun contenu du projet supprimé, progression conservée par ID. Métadonnées matière et syllabus alignées ; corrections ciblées QCM intro, curl -I, fichier alpha et sleep 3600, préflight registry/NFS/Compose et down -v. Contrôles de publication et browser étendus à la liste exacte de 7, titres, liens, canonical, redirections et mobile. PR ouvert, pas de fusion ni déploiement avant contrôles ; dev 4bb26838 et main 8488dd70 inchangés. Aucun TP réel ni nouvelle préparation complète du serveur NFS ou registre distant ; limites conservées. Prochaine action : relever contrôles exacts, corriger si nécessaire, intégrer dev puis contrôler staging et relecture avant Ansible.

Décision du formateur : ajouter une dernière leçon Docker couvrant les lacunes identifiées, sans modifier la progression des sept premières, et utiliser ce même socle dans le projet fil rouge DevOps. Proposition précédente de maintenir les neuf cours historiques actifs dans le projet annulée. PR #96 actualisé, head c8841b64f1b45d6dfca06593a8e5d158845b8dcb, branche feature/docker-matiere-review. Huit leçons canoniques Docker (1/8)–(8/8), total estimatif 560 min (9 h 20), IDs/slugs des sept leçons conservés, section finale docker/07-production (100 min estimées). TP SORIA Web : ~/soria-web et soria-web:2.0, image NGINX unprivileged à base fixée par digest choisi en lab, UID/GID vérifiés, port interne 8080, CMD/ENTRYPOINT, logs, HEALTHCHECK, variante unhealthy sans risque, PostgreSQL 17 indépendant avec secret local et volume persistant, lecture après recréation, down conservateur. Web statique n'accède pas à PostgreSQL ; aucune qualification production. Pas de nouveau modèle, réutilisation des acquis. Projet phase 3 consomme les huit mêmes leçons/URLs et IDs ; continuité phases 2/4, ordre dashboard et navigation corrigés. Neuf anciens fichiers supprimés de la collection active, archive immuable Git 94c198ec361cad13b9aea4f1fec0db1efd69c479 ; 18 anciennes URLs redirigent vers les leçons communes. Aucune suppression de données de progression ; anciennes réussites non transférées automatiquement. Contrat aval Harbor soria-web:2.0, Git sources sans secrets, Helm/Jenkins service.port 8080 et vérification targetPort/probes ; recettes aval non rejouées. Page matière/syllabus adaptés, tests publication et navigateur renforcés. PR non fusionné : vérifier exact head CI/Jenkins, corriger échecs, intégrer dev puis vérifier staging et relecture avant Ansible. Main gelé, aucun TP réel, aucun nouveau support oral.

14/12/2026 — Jenkins dev #385 success sur merge febf9d09602520008b19a7013161558fc7205864 (https://jenkins.proxbenovh.cloud/job/soria-academie-web/job/dev/385/display/redirect). Le pipeline dev inclut déploiement staging et smoke HTTPS ; confirmation par statut Jenkins exact, accès direct deploy-version.txt indisponible depuis assistant. Contrôles PR exact head 29d0a139 tous verts, arbre identique après fusion. Matière Docker et phase 3 DevOps : huit leçons communes ; leçon finale /cours/conteneurs-docker/07-production/. Main inchangé ; relecture formateur attendue avant Ansible, pas de recette réelle Docker/Kubernetes exécutée.
