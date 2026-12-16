# Architecture pédagogique active — 16/12/2026
[Version intégrale antérieure (preuves et décisions historiques, non prescriptive)](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/35f5dd9626de3eb9d56d6979d1e99f9e08fcf5b2/docs/pedagogy/LEARNING_ARCHITECTURE_REDESIGN.md).

Appliquer [PROJECT_RULES.md](../../PROJECT_RULES.md), seule autorité générale ; ce document précise l'articulation des livrables sans redéfinir leur ordre.

| Ressource | Fonction | Périmètre |
|---|---|---|
| Matières SORIA | Cours apprenant autonome : concepts, configurations, commandes, TP, diagnostics, auto-évaluation | Complet et réutilisable dans DevOps ; ne pas appauvrir pour le catalogue |
| Simulateurs | Architecture, flux et phénomènes observables | Réutilisation contextuelle de vues, phases et composants ; facultatifs pour les TP |
| Matrice apprenant | Liens, retours et périmètres utiles | Mise à jour à chaque leçon dans [SUPPORT_PARTICIPANT.md](SUPPORT_PARTICIPANT.md) |
| Script oral formateur | Discours détaillé, démonstrations, TP, temps, repères, sauts et reprises | Privé ; V1 par leçon testée pendant recette, finale après preuves, selon [SCRIPT_FORMATEUR_RULES.md](SCRIPT_FORMATEUR_RULES.md) |
| VM Support | Diagnostic, préparation et récupération technique | Exclusivement formateur, distinct des TP ; [politique](../architecture/VM_SUPPORT.md) |
| Catalogue Ambient IT | Objectifs, exercices, durée et évaluation de la classe | Sous-parcours sélectionné dans les contenus complets, exigences et prérequis préservés |

Sélection en classe : chaque sous-section reçoit un statut et une justification, non une étiquette arbitraire au niveau d'une leçon entière. Expliquer sans ambiguïté les notions retenues ; marquer précisément les parties à passer, pourquoi et où reprendre. Ajuster le conducteur au temps réel, jamais la richesse du support web. Les compléments non traités restent disponibles en autonomie. Les détails repliables permettent de choisir sans dupliquer. Le PDF apprenant distinct n'est pas décidé.

## Parcours et jalons
Docker : huit leçons canoniques et modèle central (13 vues), approuvés staging #385. Le [gabarit D04 interactif](GABARIT_SUPPORT_APPRENANT.md) approuvé le 16/12 (PED-010) remplace l'ancienne référence réseaux/Compose et Justify. Toutes les nouvelles conceptions apprenantes s'appuient sur ce modèle ; les anciennes pages D01–D03 seront reprises après D05→D08 sur instruction (PED-011), sans changer l'ordre des TP ni la preuve VM. IaC : introduction commune V3 (#386), modèle central Ansible V2 (3 vues, 13 phases, #388, favicon #392), Ansible leçon par leçon, puis Terraform et intégration dans un lot distinct. L'introduction commune est concise, sans simulateur, sommaire, encadré problème, objectifs affichés ni Mini-QCM ; explications sous les schémas repliées. Cette exception ne supprime pas les évaluations des leçons ni le QCM catalogue.

Ordre obligatoire : achever parcours web Docker/Ansible → revue intermédiaire couverture et dépendances → diagnostic et CP00 → recette à froid et conducteur V1 privé par leçon en parallèle, preuves, correctifs et développement VM Support → validation du kit, retour CP00 et contrôle clone → consolidation de la sélection, du minutage et du conducteur final. Relecture formateur à chaque livraison ; ne pas anticiper les leçons suivantes. La revue finale de toute la matière IaC (y compris Terraform/intégration) n'est pas un préalable à la formation Ambient IT. Voir [IAC_ROADMAP.md](IAC_ROADMAP.md), [ROADMAP.md](../../ROADMAP.md) et [HANDOFF.md](../../HANDOFF.md). Toute promotion production est indépendante et requiert l'audit et l'accord explicite prévus par PROJECT_RULES.
