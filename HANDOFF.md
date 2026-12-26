# HANDOFF — état actif au 26/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Attendre l'accord du formateur pour corriger le test browser Docker préexistant avant toute réintégration des trois leçons AI Studio (SITE-004).** Dev est restauré par [3e0c8ca](https://github.com/ben-edu/soria-academie-web/commit/3e0c8caffb56606e710abedeb65a3d88ef338716), arbre strictement identique à [c82324d](https://github.com/ben-edu/soria-academie-web/commit/c82324db24340db17eb21b99d9bda564f45f5c95), sans force push ; [sauvegarde](https://github.com/ben-edu/soria-academie-web/tree/backup/dev-ai-studio-2026-12-25-19ca9f5) au SHA [19ca9f5](https://github.com/ben-edu/soria-academie-web/commit/19ca9f553eb9608dd3fb9b15d31d1e5e8f2acc89) contient la passerelle Monolithe/Microservices/12-Factor et Kubernetes 0/1. Les nouvelles leçons ne sont pas dans dev restauré. Staging sert précisément 3e0c8caffb56606e710abedeb65a3d88ef338716 via Jenkins dev #5 (success, statut GitHub exact). HTTP 200 : 8 cartes Docker, 8 liens Ansible distincts, A08 et formulaire Contact restaurés. Trois GitHub Actions réussies ; browser QA [51944489538](https://github.com/ben-edu/soria-academie-web/actions/runs/51944489538) échoue au même sélecteur ancien que PR #101, 0 !== 8 malgré les 8 cartes effectivement servies. Pas de correction du test dans cette restauration exacte. Préserver la sauvegarde ; **aucun push AI Studio direct sur dev/main**, aucun Force push. Après correction autorisée et CI verte, importer dev sain, puis préparer les trois leçons sur branche isolée ; diff ciblé, revue et PR à dev. Main inchangé 2867e49d et confirmé servi.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 ; 8 cartes présentes sur dev restauré. Preuves détaillées et temps non exhaustifs. Sélecteur browser QA ancien à corriger, pas de rejeu imposé. |
| IaC / Ansible A01–A08 | Le formateur déclare le 26/12 que les refontes sont achevées ; restauration exacte des sources au 25/12, 8 liens et A08 contrôlés sur staging. A01/A02/A04 précédemment approuvées, A05 relecture différée ; aucune nouvelle recette VM ou approbation par leçon inventée. A05-13 demeure dernière preuve VM rapportée ; CP07–11 ouverts selon dossier. Budget 630 min indicatifs. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket d2e492b, staging rapporté, TP socat non confirmé. |
| Collaboration | SITE-004 : dev base canonique, lots AI Studio sur branche dédiée et PR revue ; ne pas effacer la sauvegarde. Aucun changement de Jenkinsfile, aucun déploiement main. |
| Conducteurs / VM | D04 approuvé détenu formateur, export invalide ; D05 privé approuvé et conservé, alignement ancien ; D06 non créé. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; suite et recette différées. PREP manuel CP07 achevé, base clonable non validée. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, preuve réelle, backups ; interventions VM ciblées et autorisées uniquement.
- PED-024 : futur cours bibliothèques/dépendances et matière Programming au backlog non prioritaire, aucune création autorisée.
- Gabarit, commandes simples, résultats interprétés, liens canoniques, couverture catalogue ; Terraform/intégration, promotion, kit Support, conducteurs et finitions distincts. Aucune publication production implicite.

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Atelier AI Studio](docs/pedagogy/AI_STUDIO_WORKSPACE.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md).
