# HANDOFF — état actif au 17/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**VM Support — validation réelle du kit sur VM A autorisée avant D06 ; commencer par CHECK sans mutation, ne pas rejouer le TP ni PREP CP00. Les 42 simulations hors VM et 10 contrôles Bash sont réussis.** D05 est déclaré terminé par le formateur le 17/12 (support apprenant, conducteur et tests). Le formateur annule la retouche Build Context D04 ; conserver le rendu existant. Justify au backlog de finition graphique finale, non prioritaire (PED-013). Conducteur D05 créé avec Google AI Studio et approuvé selon le formateur (confirmation du 17/12). Ne pas commencer D06 ni intervenir sur les VM sans accord.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Priorité PED-011 | Formateur demande D05 → D06 → D07 → D08, une leçon après l'autre ; refonte des anciennes leçons D01–D03 conservée au backlog après D08 ; Justify des paragraphes D04 reporté à la toute dernière finition graphique, aucune modification maintenant (PED-013). |
| D04 | Export Google validé fond/forme (PED-010), dev 68c1f80953e893a4a8bb68366cc67dc2fe34a0c0, Jenkins #407 et trois Actions success ; staging contrôlé, fidélité confirmée. TP et commandes réussis selon validation pratique formateur du 16/12 ; sorties détaillées, versions, critères CP02/T02 et temps non transmis, pas de PASS intégral documenté. Alignement conducteur V2 privé en attente (prompt remis précédemment), aucune validation de celui-ci ; passage à D05 autorisé. |
| D05 / CP03 | ZIP reçu et intégré (PR #99, head 8d6ab78c, dev d965bf78). Jenkins dev #408 success, staging SHA exact et rendu hydraté contrôlés. R03 : création fichier neuf bind RW et contrôle hôte ajoutés ; R08 : contrôle préalable NFS et référence PREP formateur explicitement distincts. D05 déclaré terminé, tests effectués selon le formateur le 17/12 ; sorties détaillées CP03/R03/R08 et preuve spécifique PREP NFS non transmises. Ne pas imposer de rejeu du cours. Le 17/12, le formateur confirme que le Script Formateur D05 a été créé avec Google AI Studio et approuvé (première déclaration le 16/12) ; fichier/version exacte, alignement source, tests et temps non communiqués. Aucun contenu privé publié. Support web D05 accepté comme terminé par le formateur. |
| Parcours Docker/Ansible | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. CP00 A préparée rapportée, base clonable non validée. D02 V1 / D03 V2 cours/TP/conducteur OK rapportés sans sorties ni temps détaillés. CHECK CP01 réel ouvert ; R04 et autres R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : CHECK CP00/CP02/CP03 renforcés, REPAIR registre avec contrôles, RESTORE A/B local candidats. CI 17/12 : syntaxe 10 fichiers et 42 simulations CP00–CP03 réussies, contrôle documentaire OK (voir inventaire). PREP NFS plan et procédure manuelle, autres RESTORE manuels. Validation réelle VM et PREP à froid ouvertes ; pas d'action mutatrice avant validation. Voir inventaire du kit.

- Suivre le [gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md) et le [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) ; recetter chaque TP, ne pas inventer durées ou preuves. Garder cadre SORIA, IDs, routes et simulateurs ; dev/staging ciblé, main gelé.
- Préserver VM B, CloudShop, NFS, cibles historiques et modèle approuvé. Pas de purge ni nouvelle remise à zéro ; retour CP00/clone après sauvegarde preuves et validation.
- Correctif de présentation IaC avant finalisation selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Historique et éléments de preuve dans le journal ; ne pas en reprendre d'anciens ordres.
