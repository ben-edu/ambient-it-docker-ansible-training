# VM Support — outils du formateur

Usage exclusif du formateur, hors TP participants. [Politique et checkpoints](../../docs/architecture/VM_SUPPORT.md) · [Règles](../../PROJECT_RULES.md) · [Reprise](../../HANDOFF.md). Copie versionnée possible sur chaque VM, sans exécution automatique. CHECK lecture seule, REPAIR ciblé, RESTORE planifié et confirmé. Base clonable : CP00 validé, pas l'état de recette actif. Ne jamais versionner secrets ou journaux privés.

## Inventaire actif au 17/12/2026

| Outil | Fonction / preuve et limite |
|---|---|
| [check-cp00.sh](diagnostics/check-cp00.sh) | Candidat CHECK, première source épinglée eef97bf4b1f20daa1aeaac337bcc6b13b9db7092. Syntaxe et exécution nominales rapportées sur A/B pour la version antérieure ; non conformité CP00 initiale sur les deux. Candidat renforcé (requêtes Docker bornées et contexte local), 4 simulations hors VM réussies pour cette version, pas de test réel. |
| [prepare-cp00.sh](prepare/prepare-cp00.sh) | Candidat PREP, commit 6d309fe2f8729bc67e2d70668e2d6ab9f5cc5b6f. Nettoyage A initial rapporté, sortie APT exhaustive et branches alternatives non fournies. Autorisation ponctuelle terminée, ne pas réexécuter maintenant ni sur B. |
| [check-cp01.sh](diagnostics/check-cp01.sh) | Candidat CHECK D01–D03, moteur local actif, client/API, conteneurs, ports et inspection facultative. Syntaxe et 8 simulations OK hors VM ; pas de validation sur A/B. |
| [Fiche CP01](checkpoints/CP01.md) | Symptômes, vérifications et actions manuelles ciblées. |
| [test-check-cp01.py](validation/test-check-cp01.py) | Tests simulés, pas de recette VM ni de PASS CP01. |
| [CHECK CP02](diagnostics/check-cp02.sh) / [fiche](checkpoints/CP02.md) | Candidat lecture seule images/registre ; distingue absence et échec d'inspection ; non exécuté en VM ; simulation réussie. |
| [CHECK CP03](diagnostics/check-cp03.sh) / [fiche](checkpoints/CP03.md) | Candidat lecture seule stockage/NFS ; table noyau sans lecture de chemin monté ; non exécuté en VM ; simulation réussie. |
| [PREP NFS](prepare/prepare-cp03-nfs.sh) | Préflight et plan uniquement ; aucune installation/configuration automatique. |
| [REPAIR registre](recovery/repair-registry-cp02.sh) | Candidat démarrage ciblé avec garde configuration/port et confirmation de la VM ; simulations réussite/refus/rejeu OK ; ne pas appliquer avant validation VM. |
| [RESTORE volume local CP03](recovery/restore-cp03-volume.sh) | Candidat recréation de vol03-a ou vol03-b absent, uniquement sur vol03-data local existant, sans pull ni copie initiale ; simulations réussite/refus/rejeu OK ; ne pas appliquer avant validation VM. |
| [Tests CP02/CP03](validation/test-cp02-cp03.py) | 30 cas simulés OK, sans Docker réel ; résultats distincts du TP. |
| [Contrôle syntaxe](validation/check-syntax.sh) | Bash -n : 10 fichiers OK, sans exécution des outils. |

## CP07 — préparation du lab Ansible (PED-027, à réaliser)

Préparation manuelle terminée sur la VM de recette ; téléchargement, précontrôles, build de l'image de classe et démarrage des trois cibles sur le réseau/ports attendus attestés (dossier A02-03 à A02-07). Collision ancienne recette contournée par noms projet/image/réseau distincts, ports communs à protéger ; trois empreintes distinctes, SSH strict, Python 3.12.3 et sudo non interactif attestés sur chaque cible ; contrôle d'état initial positif. Le formateur questionne l'ordre des travaux ; outils CP07 à concevoir après arbitrage, non prérequis à la reprise pédagogique. Concevoir PREP CP07 et CHECK/récupération ciblée, scénarios nominal/erreur/rejeu, limites et validation VM séparée. Trois cibles SSH/Python fournies aux apprenants avant le TP, pas de HAProxy/Nginx installés ; préserver les inventaires à construire en classe, les autres labs et les clés uniques de chaque VM. CP00 reste propre ; préparation après disponibilité de Docker, pas de déploiement sur les VM participants sans instruction. Ne pas ajouter de nouveau script avant recette manuelle. [Dossier](../../docs/pedagogy/ANSIBLE_REDESIGN_LOG.md).

## Utilisation des CHECK

CP02/CP03 : depuis la racine du dépôt, `bash labs/vm-support/diagnostics/check-cp02.sh` ou `bash labs/vm-support/diagnostics/check-cp03.sh`. Lire les fiches ; absence après nettoyage normale. Rapports privés. PREP NFS ne fait qu'afficher un plan ; RESTORE de données, bind et NFS reste manuel et confirmé. Pour la seule recréation d'un conteneur A/B manquant, voir le candidat RESTORE volume local et les gardes de la fiche CP03. Ne jamais exécuter PREP CP00 pour valider ces outils.

Depuis une copie versionnée du fichier source, `bash -n check-cp00.sh`, puis `bash check-cp00.sh` en utilisateur normal. Si l'inventaire Docker est reporté faute de droits, une nouvelle exécution après authentification sudo habituelle peut être nécessaire. Ne pas lancer un moteur arrêté pour compléter un diagnostic. Rapport à examiner ; aucun PASS automatique. Sondes HTTPS en lecture seule sans authentification.

CP01 : `bash -n check-cp01.sh`, puis `bash check-cp01.sh` (nom ou ID de conteneur facultatif en argument). Si accès socket insuffisant, relancer explicitement avec sudo après avoir vérifié autorisation et VM ; aucun sudo implicite, moteur distant, démarrage, suppression ou changement de droits. Rapport local pouvant contenir noms/adresses. Test séparé : `python3 labs/vm-support/validation/test-check-cp01.py` depuis racine. Le succès D03 rapporté ne valide pas le CHECK.

## Validation hors VM

Depuis la racine du dépôt : `bash labs/vm-support/validation/check-syntax.sh`, `python3 labs/vm-support/validation/test-check-cp00.py`, `python3 labs/vm-support/validation/test-check-cp01.py`, `python3 labs/vm-support/validation/test-cp02-cp03.py`, `python3 tools/check_project_docs.py`. Résultats du 17/12/2026 : [GitHub Actions](https://github.com/ben-edu/ambient-it-docker-ansible-training/actions/runs/50028307830) à `a868677d44aa89de325099c8952944dd74b4a983` : 10 scripts Bash, 4 cas CP00, 8 CP01 et 30 CP02/CP03 OK ; contrôle structurel 17 documents, 219 liens locaux, 21 décisions. Les simulations utilisent une copie de test et un socket Unix inerte. Elles ne valident pas Docker/NFS réel. Ne pas exécuter les scripts mutateurs sur A/B pour satisfaire ces tests.

## Affectation et préparation

A recette principale, B réserve/support intacte (NFS, SSH, CloudShop). Préparation initiale A rapportée le 15/12 ; CHECK HTTPS 200 Docker/PyPI/Galaxy, 301 raw GitHub, 401 registry attendu. /var/lib/docker, /var/lib/containerd et /etc/docker absents ; docker et containerd inactive, ssh active. Pas de sortie APT complète ni preuve command -v ; base fonctionnelle admise sous réserve pour CP01, ni OS neuf, ni PASS clonage. Aucun nouveau cycle CP00 maintenant.

Le PREP initial gardait Ubuntu 24.04, moteur local actif, aucun conteneur/volume, stockage standard, absence de workload runtime/montage de stockage, purge ciblée Docker CE/CLI/Compose/Buildx/containerd, confirmation APT, retrait données/config/dépôt/clé Docker dédiés, apt update sans upgrade. Pas d'autoremove ou modification volontaire SSH, Guacamole, réseau et fichiers personnels. Cette description explique l'outil existant, non une consigne d'exécution. Toute nouvelle restauration exige préflight et accord distinct.

Développer les aides manquantes selon incidents réels, tester chemins nominal/erreur/rejeu, préserver autres labs, séparer preuve outil de preuve TP. Voir [journal](../../docs/governance/RECETTE_LOG.md) ; [version antérieure complète](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/2dbf526ca1a9990e68d5244658438d4b9379c705/labs/vm-support/README.md) non prescriptive.
