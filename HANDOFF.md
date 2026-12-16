# HANDOFF — état actif au 16/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**D05 — attendre les sources/ZIP Google AI Studio annoncés par le formateur, puis contrôler le contenu, le design D04 et R03/R08 avant intégration ciblée sur staging.** Le formateur annule la retouche Build Context D04 ; conserver le rendu existant. Justify au backlog de finition graphique finale, non prioritaire (PED-013). Conducteur D05 approuvé selon le formateur. Ne pas anticiper D06.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Priorité PED-011 | Formateur demande D05 → D06 → D07 → D08, une leçon après l'autre ; refonte des anciennes leçons D01–D03 conservée au backlog après D08 ; Justify des paragraphes D04 reporté à la toute dernière finition graphique, aucune modification maintenant (PED-013). |
| D04 | Export Google validé fond/forme (PED-010), dev 68c1f80953e893a4a8bb68366cc67dc2fe34a0c0, Jenkins #407 et trois Actions success ; staging contrôlé, fidélité confirmée. TP et commandes réussis selon validation pratique formateur du 16/12 ; sorties détaillées, versions, critères CP02/T02 et temps non transmis, pas de PASS intégral documenté. Alignement conducteur V2 privé en attente (prompt remis précédemment), aucune validation de celui-ci ; passage à D05 autorisé. |
| D05 / CP03 | Dossier TXT + PNG référence D04 livrés, MDX exact b1e735b18a353408504ba4853cbed8b0b4dfca09. R03 création fichier neuf bind RW et R08 PREP NFS séparée ouverts ; exercices D05 non testés à froid. Preuve NFS mono-VM historique circonscrite au prototype. Le 16/12, le formateur déclare le Script Formateur D05 créé et approuvé ; fichier/version exacte, alignement source, tests et temps non communiqués. Aucun contenu privé publié. Cette validation ne vaut ni validation du redesign web D05 ni recette CP03. |
| Parcours Docker/Ansible | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. CP00 A préparée rapportée, base clonable non validée. D02 V1 / D03 V2 cours/TP/conducteur OK rapportés sans sorties ni temps détaillés. CHECK CP01 réel ouvert ; R04 et autres R/T aux CP concernés. |

## Gardes / travaux distincts

- Suivre le [gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md) et le [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) ; recetter chaque TP, ne pas inventer durées ou preuves. Garder cadre SORIA, IDs, routes et simulateurs ; dev/staging ciblé, main gelé.
- Préserver VM B, CloudShop, NFS, cibles historiques et modèle approuvé. Pas de purge ni nouvelle remise à zéro ; retour CP00/clone après sauvegarde preuves et validation.
- Correctif de présentation IaC avant finalisation selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Historique et éléments de preuve dans le journal ; ne pas en reprendre d'anciens ordres.
