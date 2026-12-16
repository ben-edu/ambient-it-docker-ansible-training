# HANDOFF — état actif au 16/12/2026

> Photographie de reprise, non journal historique. Autorité [PROJECT_RULES](PROJECT_RULES.md) ; [ROADMAP](ROADMAP.md) pour les jalons ; [journal](docs/governance/RECETTE_LOG.md) pour les preuves et livraisons ; [registre](docs/governance/DECISION_REGISTER.md) pour les choix.

## Point de reprise immédiat

**CP02 / D04 — le formateur relit et teste simultanément sur VM A le conducteur privé V1 de Docker (4/8) Images, Dockerfile, Registry et multi-stage, puis transmet son retour (résultats, incidents, temps si disponibles) avant décision sur D05.** Ne pas refaire D02/D03 ni anticiper D05. Le CHECK CP01 éventuellement utilisé reste un diagnostic distinct du TP, à tester sur VM autorisée.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Dernière tâche | Consolidation documentaire sur demande du formateur : entrée obligatoire par tâche, registre/journal séparés, contrôle structurel, HANDOFF allégé. Sources ChatGPT de remplacement préparées pour le formateur ; substitution effective à sa charge. |
| Cours Docker/Ansible web | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. Recette réelle complète non réalisée. |
| CP00 / CP01 | A préparée pour recette (base fonctionnelle admise avec réserve de preuve exhaustive, non clonable validée). D02 V1 / D03 V2 cours, TP et conducteur OK rapporté par le formateur ; sorties/versions/durées détaillées non transmises. D03 V1 rejeté. |
| CP02 / D04 | `Script_Formateur_Docker_04_Images_V1.html` livré en privé ; 65 min indicatives, 8 séquences, 52 lignes de sélection. Source SORIA `167ffaca50b9633ba08253ab39825cb1f20f79a0`, MDX `docker-03-images.mdx`, blob `42621287b66129943c6d35256aeb0505fbf993ff`. Contrôles source/HTML/JS simulés OK ; navigateur local indisponible, VM non testée, CP02 ouvert. |
| VM Support | CHECK CP00 exécuté nominalement A/B ; PREP A nettoyage rapporté ; CHECK CP01 candidat contrôlé hors VM (8 simulations), test réel ouvert. B réserve/support intacte ; préserver CloudShop, NFS, cibles SSH historiques. Aucun REPAIR/RESTORE automatique. |
| Corrections | R01/R02 intégrées (preuve détaillée CP01 non reçue) ; R03/R08 avant CP03, R04 avant CP04, R05/R06/R07/R09 aux CP concernés. [Matrice R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md). |

## Gardes / travaux distincts

- Dernier constat SORIA dev `167ffaca` : Jenkins #401 et deux Actions success, Docker preview browser QA en échec ; staging non attesté. Corriger le lot Linux distinct **avant toute nouvelle modification SORIA**, sur instruction ; CP02 privé/VM indépendant. Main SORIA gelé. Complément Linux hors 21 h.
- Correctif de présentation IaC différé, sur instruction avant finalisation ; critères dans [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md). Terraform/intégration et promotion distincts.
- Ne pas réinitialiser A ni cloner l'état de recette actif. Retour CP00 et validation du clone après sauvegarde des preuves. Ne pas rouvrir anciens conducteurs, modifier modèles approuvés, toucher B ou exposer de secrets.

## Références de reprise

[Contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Critères CP02](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [Matrice liens modèles](docs/pedagogy/SUPPORT_PARTICIPANT.md).

Version complète antérieure, non prescriptive : [HANDOFF au 2dbf526c](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/2dbf526ca1a9990e68d5244658438d4b9379c705/HANDOFF.md). Les preuves et anciennes décisions sont conservées dans Git et le journal ; ne pas les réintroduire comme ordres actifs.
