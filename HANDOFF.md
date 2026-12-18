# HANDOFF — état actif au 18/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-020 — commencer la refonte IaC/Ansible.** Docker D01–D08 et page matière redessinés par Build, contenus staging approuvés par le formateur le 18/12 ; dev `1f0dd6e0fcc1623b2c2e1d5983cbc9b8407c9b32`, deux Actions success, déploiement Jenkins rapporté. Main reste 2867e49d. Conserver les étapes Docker restantes : recette TP, kit, conducteurs alignés, finition et promotion distincte. Maintenant : introduction IaC commune non numérotée, préserver tous les visuels et harmoniser couleurs, optimiser textes ; séparer les parcours dans la page matière comme Docker. Puis Ansible 1–8 une leçon à la fois sur instruction ; Terraform/intégration différés. Voir [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md).

## État courant

| Élément | État vérifié / limite |
|---|---|
| PED-014 / atelier | ZIP privé et bootstrap ; 45 blobs exacts D04/D05 ; build non exécuté (cache npm absent). Remix privé créé, consignes vérifiées ; Loading code, import/export non démontrés. |
| PED-016 / simplification | PED-015 abandonnée sur décision formateur ; suppression des quatre fichiers candidats du dépôt technique. Job `SORIA-AI/soria-ai-design` rapporté créé, suppression Jenkins non vérifiée ; aucun worker dédié créé selon dernier état rapporté. Conserver `soria-gemini-api-key` et son dossier si nécessaire. Aucun appel API dédié. Import direct Build réussi ; défaut dev et cible dev vérifiés, synchronisations manuelles formateur les 18/12 (bouton libellé Force push, commits effectivement descendants, pas de réécriture observée). Main immobile ; garder contrôle du diff et accord explicite. indicateur protected=false pour main et dev, protections à examiner avant liaison directe. Le ZIP n'est pas souhaité comme flux courant. Managed Agents retirés du plan actif ; runtime IA au backlog distinct. |
| Séquence | D01–D08 et page matière approuvés le 18/12, recettes détaillées distinctes. D04–D08 références pratiques ; D01 référence théorique ; Parcours TP D02–D08, D01 sans panneau. PED-017 : liberté graphique, scénario utile, résultat et objectif en fin de petite séquence ; consignes approuvées et placées en Custom instructions selon retour formateur ; texte corrigé à remplacer. Nouveaux conducteurs différés jusqu'à stabilisation des supports ; D06 conducteur non créé. Justify D04 à la dernière finition, conserver schéma (PED-013). Refonte IaC/Ansible prioritaire PED-020. |
| D04 | Export approuvé fond/forme (PED-010), dev 68c1f809, Jenkins #407 et trois Actions success ; staging contrôlé. TP réussi rapporté le 16/12, preuves détaillées CP02/T02 et temps absents. Conducteur détenu par formateur, produit avec ChatGPT ; alignement exact non vérifié. |
| D05 / CP03 | ZIP intégré PR #99, dev d965bf78, Jenkins #408 success, staging SHA/rendu contrôlés. R03 fichier neuf bind RW + contrôle hôte ; R08 précontrôle NFS et PREP distinct. TP et support web déclarés terminés 17/12 ; preuves détaillées CP03/R03/R08/PREP NFS et temps non transmis, pas de rejeu imposé. Conducteur Google AI Studio approuvé selon formateur ; HTML et sources récupérés en privé, alignement exact ouvert. |
| Parcours Docker/Ansible | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. CP00 A préparée rapportée, base clonable non validée. D02 V1/D03 V2 cours/TP/conducteur OK rapportés sans preuves détaillées. CHECK CP01 réel ouvert ; R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : candidats CHECK/REPAIR/RESTORE ; CI 17/12, 10 contrôles Bash et 42 simulations OK. PREP NFS plan/procédure manuelle, autres RESTORE manuels. Développement, recette réelle VM et PREP à froid à poursuivre en parallèle de la conception apprenant ; pas de mutation avant autorisation.
- [Gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) et critères catalogue ; préserver routes, IDs, simulateurs, preuves et séparation formateur. Réconciliation PED-018 publiée ; conserver les garde-fous de publication.
- Préserver VM B, CloudShop, NFS, cibles historiques ; sauvegarde preuves puis retour CP00/clone. Correctif IaC avant finalisation selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Détails et historique dans le journal ; ne pas suivre ses anciennes reprises.
