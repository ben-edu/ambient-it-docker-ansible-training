# HANDOFF — état actif au 16/12/2026

> Photographie de reprise, non journal historique. Autorité [PROJECT_RULES](PROJECT_RULES.md) ; [ROADMAP](ROADMAP.md) ; [journal](docs/governance/RECETTE_LOG.md) ; [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**CP02 / D04 — le formateur relit la seconde version (atelier guidé) de la page Images sur [staging](https://staging.soria-academie.fr/cours/conteneurs-docker/03-images/) et transmet son retour pédagogique avant toute autre modification.** La révision du conducteur est expressément reportée ; ne pas anticiper D05.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Dernière tâche | Première révision D04 rejetée : trop de théorie initiale, exploitation insuffisante de la largeur. Refonte web PED-006 autorisée : atelier guidé, colonnes adjacentes, schémas au moment du geste, détails repliables et largeur ciblée ; 20 blocs TP identiques dans leur ordre, 3 liens et retours intacts. Dev `1f9d30541cf28c265296966bd62106eb03dabbfd`, MDX `1f85191c3a2c1aca4983f87cba7bc1a4329def34`. Jenkins #405 success ; Actions 49814381660, 49814381640, 49814381631 success ; 6 largeurs, régression des colonnes et syntaxe exacte des 20 blocs, 3 retours du modèle ; deploy-version.txt commit exact sur dev ; navigateur réel 1363 px, corps 1292 px, colonnes 434/842 px, 4 figures sans débordement, 13 détails, 20 blocs et 3 liens observés, contrôle visuel des 4 figures. |
| Cours Docker/Ansible web | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. Recette réelle complète non réalisée. |
| CP00 / CP01 | A préparée pour recette (réserve preuve exhaustive, base clonable non validée). D02 V1 / D03 V2 cours, TP et conducteur OK rapportés ; sorties et temps détaillés non reçus. D03 V1 rejeté. |
| CP02 / D04 | Ouvert, aucune preuve d'exécution réelle ni durée mesurée. Conducteur privé `Script_Formateur_Docker_04_Images_V1.html` (65 min indicatives, 8 séquences, 52 lignes) préparé sur source antérieure `167ffaca`, non aligné sur la correction web nouvelle ; ne pas le modifier avant instruction. |
| VM Support | CHECK CP00 exécuté nominalement A/B ; PREP A nettoyage rapporté ; CHECK CP01 candidat contrôlé hors VM, test réel ouvert. B réserve/support intacte ; aucun REPAIR/RESTORE automatique. |
| Corrections | R01/R02 intégrées (preuve détaillée CP01 non reçue) ; R03/R08 avant CP03, R04 avant CP04, R05/R06/R07/R09 aux CP concernés. [Matrice R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md). |

## Gardes / travaux distincts

- Blocage CI Linux corrigé par `a3096351`, Jenkins #402, trois Actions success et staging exact vérifié. Complément Linux facultatif hors 21 h. Main SORIA gelé.
- Correctif de présentation IaC sur instruction avant finalisation ([IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md)) ; Terraform/intégration et promotion distincts.
- Ne pas réinitialiser A ni cloner l'état actif. Préserver B, CloudShop, NFS, cibles historiques et modèle approuvé. Retour CP00 et clone après sauvegarde des preuves. Aucun secret à exposer. Sources ChatGPT de remplacement préparées auparavant ; substitution effective à la charge du formateur.

## Références de reprise

[Contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Critères CP02](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [Matrice liens modèles](docs/pedagogy/SUPPORT_PARTICIPANT.md).

Les preuves antérieures sont conservées dans Git et le journal ; voir [HANDOFF historique](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/5c0a79353d05dd03dd70f26afaad61c1820edad8/HANDOFF.md), non prescriptif.
