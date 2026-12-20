# HANDOFF — état actif au 20/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-020 — terminer le contrôle du lot IaC/Ansible sur staging.** Refonte de l'introduction et de la matière puis A01–A08 réalisée dans Build ; push dev et déploiement staging rapportés par le formateur. Les huit titres numérotés et leurs brouillons sont constatés au SHA [6591bdc9](https://github.com/ben-edu/soria-academie-web/commit/6591bdc9c7e10c955ca35b45fc8065d09b6ac2e3). Repository validation et BTS publication QA réussis ; [browser QA #115](https://github.com/ben-edu/soria-academie-web/actions/runs/50543906323) échoue sur « shared Docker has eight lessons » (0 détectée, 8 attendues). Diagnostiquer cette régression ou incompatibilité de test et obtenir la validation formateur du contenu sur staging avant de clôturer le lot. Récupérer le véritable HTML D04 en parallèle ; D05 reçu et identique à la référence privée. Aucun changement de site ni promotion main réalisé ici.

## État courant

| Élément | État vérifié / limite |
|---|---|
| PED-014 / atelier | Références privées et bootstrap conservés ; remix créé, import/export non démontrés. |
| PED-016/019 | Build → dev → Jenkins/staging ; main production. Pilote IA dédié abandonné ; credential Gemini conservé sans usage. Nettoyage job Jenkins à confirmer. Contrôler diff et ascendance avant sync ; aucun force push destructif. |
| Séquence | D01–D08 et page matière approuvés le 18/12, recettes détaillées distinctes. D04–D08 références pratiques ; D01 référence théorique ; Parcours TP D02–D08, D01 sans panneau. PED-017 : liberté graphique, scénario utile, résultat et objectif en fin de petite séquence ; consignes approuvées et placées en Custom instructions selon retour formateur ; texte corrigé à remplacer. Nouveaux conducteurs différés jusqu'à stabilisation des supports ; D06 conducteur non créé. Justify D04 à la dernière finition, conserver schéma (PED-013). Refonte IaC/Ansible livrée selon retour, contrôle final ouvert. |
| D04 | Export approuvé fond/forme (PED-010), dev 68c1f809, Jenkins #407 et trois Actions success ; staging contrôlé. TP réussi rapporté le 16/12, preuves détaillées CP02/T02 et temps absents. Conducteur approuvé antérieurement et détenu par le formateur ; export reçu le 20/12 invalide (page Cookie check), vrai fichier à récupérer ; alignement exact non vérifié. |
| D05 / CP03 | ZIP intégré PR #99, dev d965bf78, Jenkins #408 success, staging SHA/rendu contrôlés. R03 fichier neuf bind RW + contrôle hôte ; R08 précontrôle NFS et PREP distinct. TP et support web déclarés terminés 17/12 ; preuves détaillées CP03/R03/R08/PREP NFS et temps non transmis, pas de rejeu imposé. Conducteur Google AI Studio approuvé selon formateur ; HTML renvoyé le 20/12, identique octet pour octet à la référence privée déjà sauvegardée ; alignement exact ouvert. |
| Parcours Docker/Ansible | Docker web approuvé ; Ansible A01–08 refondus, rapportés livrés sur staging, approbation finale et recette VM ouvertes. Main inchangé 2867e49d. CP00 A préparée rapportée, base clonable non validée. D02 V1/D03 V2 cours/TP/conducteur OK rapportés sans preuves détaillées. CHECK CP01 réel ouvert ; R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : candidats CHECK/REPAIR/RESTORE ; CI 17/12, 10 contrôles Bash et 42 simulations OK. PREP NFS plan/procédure manuelle, autres RESTORE manuels. Développement, recette réelle VM et PREP à froid à poursuivre en parallèle de la conception apprenant ; pas de mutation avant autorisation.
- [Gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) et critères catalogue ; préserver routes, IDs, simulateurs, preuves et séparation formateur. Réconciliation PED-018 publiée ; conserver les garde-fous de publication.
- Préserver VM B, CloudShop, NFS, cibles historiques ; sauvegarde preuves puis retour CP00/clone. Finaliser contrôle IaC selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Détails et historique dans le journal ; ne pas suivre ses anciennes reprises.
