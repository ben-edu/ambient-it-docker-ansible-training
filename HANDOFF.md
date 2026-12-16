# HANDOFF — état actif au 16/12/2026

> Photographie de reprise, non journal historique. Autorité [PROJECT_RULES](PROJECT_RULES.md) ; [ROADMAP](ROADMAP.md) ; [journal](docs/governance/RECETTE_LOG.md) ; [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**CP02 / D04 — le formateur relit l’aperçu HTML privé `Docker_04_Images_Atelier_01-03_V3.html` et transmet son retour avant toute intégration web.** La révision du conducteur est expressément reportée ; ne pas anticiper D05.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Dernière tâche | Le formateur apprécie la présentation de l’atelier guidé PED-006 mais juge la progression insuffisante. Aperçu HTML privé §§01–03 livré sur demande : analogie cuisine, création Nano explicite, rôle du script, build/test/cache séparés, .dockerignore reporté, besoin de distribution et cycle vérifié décrit. QA statique : 35 blocs, six figures, six détails, syntaxe JS, deux liens modèle, ordre et littéraux critiques contrôlés ; navigateur local indisponible, TP non rejoué. Validation pédagogique attendue. Staging reste au dev `1f9d30541cf28c265296966bd62106eb03dabbfd` (Jenkins #405 ; preuves au journal). Section 04, conducteur, VM et production inchangés. |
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
