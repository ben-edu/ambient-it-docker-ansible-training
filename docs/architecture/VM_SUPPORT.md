# VM Support — politique active d'assistance formateur

Décision approuvée le 15/12/2026. Autorité : [PROJECT_RULES](../../PROJECT_RULES.md). Reprise : [HANDOFF](../../HANDOFF.md). État des outils et preuves actualisés dans le [kit](../../labs/vm-support/README.md).

## Périmètre
Outils exclusivement destinés au formateur, pour préparer son environnement et intervenir ponctuellement si un incident perturbe la classe. Les participants ne lancent pas ces scripts ; ils exécutent les TP du cours web. PREP (préparation privée), SUPPORT (assistance ponctuelle), CLASS (manipulations pédagogiques), RECETTE (le formateur exécute les TP comme un apprenant) sont distincts. Un exercice restauré ne prouve pas sa réussite manuelle.

Une copie versionnée du kit pourra rester sur chaque VM, dans un dossier dédié, par exemple /opt/soria/vm-support (emplacement à confirmer après diagnostic), non modifiable par un compte ordinaire. Le formateur l'utilise par SSH ou console si nécessaire ; aucun lancement automatique, aucune surveillance permanente. Dépôt public : usage réservé ne signifie pas confidentialité du code. Aucun secret, clé privée, inventaire réel des participants ni journal nominatif dans Git. Aucun lien pédagogique vers les scripts.

## Arborescence approuvée
```text
labs/vm-support/
  README.md
  lib/
  diagnostics/
  prepare/
  checkpoints/
  recovery/
  validation/
  clone/
```
| Dossier | Fonction |
|---|---|
| lib | Fonctions communes, vérification, journal, plan |
| diagnostics | Lecture seule : OS, ressources, paquets, services, ports, Docker/Ansible si présents |
| prepare | Préparation technique du profil initial |
| checkpoints | États attendus, dépendances, objets et fichiers |
| recovery | Réparations et restaurations ciblées |
| validation | Tests des outils, critères d'acceptation |
| clone | Checklist CP00, préparation et validation des clones |

Le [README](../../labs/vm-support/README.md) matérialise la racine ; les sous-dossiers sont créés avec leurs premiers fichiers utiles pendant la recette. Premier outil candidat CHECK : [check-cp00.sh](../../labs/vm-support/diagnostics/check-cp00.sh), source épinglée eef97bf4b1f20daa1aeaac337bcc6b13b9db7092, relecture Git effectuée, syntaxe et exécution nominales rapportées sur les deux VM le 15/12/2026 ; branches alternatives à vérifier. Pas de PASS automatique. Ne pas modifier labs/mono-vm-probe.

## Checkpoints
| ID | État attendu |
|---|---|
| CP00 | Ubuntu GUI prêt, outils de base et kit support seulement ; Docker/Compose et Ansible non installés, aucune image ni cible de lab préchargée |
| CP01 | Docker Engine installé et fonctionnel ; [fiche D01–D03](../../labs/vm-support/checkpoints/CP01.md) |
| CP02 | Images et registre privé |
| CP03 | Volumes, bind mounts et NFS |
| CP04 | Réseaux et HAProxy |
| CP05 | Docker Compose |
| CP06 | Ansible Core installé et vérifié |
| CP07 | Cibles SSH et inventaires prêts |
| CP08 | Playbooks HAProxy/Nginx convergés |
| CP09 | Variables, conditions, boucles, handlers, templates et rôles |
| CP10 | Vault fictif et gestion des erreurs |
| CP11 | Automatisation Docker, HTTP, rejeu, récupération et nettoyage ciblé |

Pour chaque checkpoint, préciser lors de la recette : version du cours, prérequis, fichiers/objets exacts, état attendu, critères de réussite, dépendances, récupération et limites. Ces états ne sont pas des snapshots hyperviseur déjà disponibles. Ne pas supposer que tous les labs restent actifs ; respecter leur continuité et leur nettoyage. CP00 seul est l'état initial de clonage.

## Interventions
CHECK : lecture seule par défaut, rapport d'écarts. REPAIR : corriger le défaut identifié, préserver les travaux valides. RESTORE : remettre une portion du lab à un état connu, présenter le périmètre et les pertes éventuelles avant confirmation ; sauvegarder les éléments utiles. Retour complet : préférer snapshot/base saine avec Pascal plutôt qu'une purge globale.

Commandes courtes, vérification de cible/propriété des objets, plan avant restauration, confirmation des changements destructifs, journal local sans secrets, contrôles après action, codes de retour utiles, idempotence quand pertinente. Une VM sélectionnée à la fois par défaut ; aucune opération en masse implicite. Préserver CloudShop, autres labs, données apprenants, Guacamole et SSH. Aucun changement arbitraire de droits, réseau ou service d'accès. Les diagnostics CP00 ne dépendent pas de Docker/Ansible. Développer selon les incidents réels, tester chemins nominal, erreur et rejeu ; ne pas déclarer un outil validé sur contrôle statique seul. Si récupération sûre impossible, le signaler.

## Pascal — coordination simple
Demander uniquement l'accès SSH direct aux VM de la session indépendamment de Guacamole, les informations de connexion et droits nécessaires au dépannage selon sa méthode habituelle, ainsi que la méthode de snapshot/restauration et clonage. Ne pas imposer VPN, bastion ou nouvelles formalités si non nécessaires. Participants : Guacamole normal. Accès réels hors dépôt ; aucun changement d'infrastructure sans accord du responsable.

## Recette et base de clonage

Décision explicite suivante du formateur : les données de A sont dispensables ; pas d'archivage des images ou données Docker de A avant remise à zéro. Cette décision remplace la proposition de mise à l'écart réversible pour A seulement. B et ses ressources CloudShop/NFS/SSH restent intactes. Outil candidat prepare/prepare-cp00.sh, commit 6d309fe2f8729bc67e2d70668e2d6ab9f5cc5b6f : garde Ubuntu 24.04, moteur local actif, aucun conteneur/volume, stockage standard, absence de workload runtime identifié et de montage de stockage ; purge APT des seuls paquets Docker CE/CLI/Compose/Buildx/containerd, confirmation APT habituelle, suppression des données/config Docker et dépôt/clé Docker dédiés, apt update sans upgrade. Pas d'autoremove, ni modification volontaire SSH, Guacamole, réseau ou fichiers personnels. Réinstallation Ubuntu non nécessaire pour une base fonctionnelle de recette ; clonage final à valider séparément. Source relue, exécution réelle non vérifiée. Prochaine action : formateur exécute sur A seulement après bash -n, puis relance CHECK et transmet résultat. Aucun PASS CP00 anticipé.

15/12/2026 — décision formateur : ne pas attendre un aller-retour avec Pascal pour préparer CP00. Préparer localement A (VM de recette), de manière ciblée et réversible, sans réinstallation de l'OS ni changement d'infrastructure. Préflight préalable : confirmer identité A, absence de conteneurs/volumes, dépendances Docker/containerd et éventuels services Kubernetes, chemins de stockage et montages, simulation APT. Conserver données/images CloudShop et historiques par mise à l'écart réversible, pas de prune ni suppression globale ; ne pas toucher B, SSH, Guacamole, réseau ou données personnelles. Ensuite seulement préparer retrait des paquets et configuration Docker de cours, contrôle CP00. Une remise en état fonctionnelle pour la recette n'est pas une image OS neuve ni une validation de clonage ; sauvegarde hors future base et coordination Pascal restent nécessaires avant clonage. Aucun retrait exécuté à cette étape.
Diagnostiquer les deux VM actuellement accessibles au formateur, comparer leur état et confirmer la disponibilité pour la session avant toute remise en état ; ne pas assimiler aux preuves historiques. Ne pas modifier l'ancienne affectation Kubernetes ni les ressources CloudShop préexistantes. Affectation approuvée le 15/12/2026 : A = recette principale et future base CP00 si disponibilité confirmée avec Pascal ; B = réserve/support et essais ciblés du kit, préserver lab historique NFS/SSH et CloudShop. Les deux diagnostics sont consignés dans HANDOFF ; aucune VM ne satisfait encore CP00. Les identifiants/adresses restent hors dépôt. Préserver les données utiles. Établir CP00 via snapshot sain, base propre ou remise en état ciblée. Le formateur exécute les TP dans l'ordre de classe, installe Docker et Ansible conformément au catalogue, relève versions, durées, preuves et incidents ; l'assistant accompagne, corrige le cours et développe les outils selon les besoins. Tester les outils séparément.

Après réussite, sauvegarder les preuves et remettre la VM du formateur à CP00 pour permettre à Pascal de la cloner. L'ancienne interdiction vise l'état de recette actif/non nettoyé, non une VM revenue à CP00 et validée. Préférer snapshot initial sain si disponible. Conserver outils de base et kit support validé, pas installations/objets de TP. Contrôler absence de clés de lab, secrets Vault, caches d'authentification, historiques sensibles, .state, .venv et données personnelles. Ne jamais cloner la clé privée du formateur. Pascal applique sa méthode de régénération des identités machine, hostname/réseau et clés SSH hôtes ; ne pas effacer automatiquement ces identités sur une VM en service. Valider un clone : identité distincte, Guacamole, SSH autorisé, ressources, accès réseau, CP00 conforme et kit disponible. Possibilités réelles de snapshot/clone et accès à confirmer.

## Ordre actif
1. Enregistrer cette décision (présent lot documentaire).
2. Sur instruction, revue intermédiaire et plan de recette par l'assistant, validation des points utiles par le formateur.
3. Diagnostic VM, premier kit CHECK et préparation CP00 locale réversible sur A sans attendre Pascal ; coordination simple pour accès/clonage lorsque nécessaire.
4. Recette réelle par le formateur guidé par l'assistant, corrections et simplification des commandes ; développement/test progressifs des outils.
5. Validation des outils, sauvegarde preuves, retour CP00, préparation clonage et contrôle d'un clone.
6. Consolidation de la matrice de sélection, du QCM et du conducteur final d'après temps/preuves réels. V1 privée par leçon testée pendant recette (voir SCRIPT_FORMATEUR_RULES). Repères SUPPORT privés, jamais enseignés.

Aucun changement des objectifs catalogue, du contenu apprenant ou de l'ordre d'écriture du conducteur. Aucun script exécuté, aucune VM clonée, aucune nouvelle preuve de recette.

Décision formateur du 15/12/2026 : le conducteur V1 privé est testé simultanément à la recette de chaque leçon. Les outils SUPPORT restent distincts des manipulations pédagogiques. Voir SCRIPT_FORMATEUR_RULES.md.

## CHECK CP01 — 16/12/2026
Le formateur rapporte D02 et D03 réussis. [check-cp01.sh](../../labs/vm-support/diagnostics/check-cp01.sh) candidat : lecture seule, moteur système local déjà actif, client/API, conteneurs, ports et inspection d'une cible donnée. [Fiche CP01](../../labs/vm-support/checkpoints/CP01.md) ; [tests simulés](../../labs/vm-support/validation/test-check-cp01.py) : syntaxe et 8 cas OK hors VM, pas de test nominal réel Ambient IT. Le script ne déclenche pas de réparation, de réinstallation ou de démarrage ; aucune panne réelle rapportée. Développer REPAIR/RESTORE lorsqu'un incident ou un besoin réel le justifie. Ne pas répéter les TP D03. Les anciennes mentions « aucun script » décrivent les décisions historiques, non l'état actuel.
