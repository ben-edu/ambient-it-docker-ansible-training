# HANDOFF — état actif au 26/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Compléter la fiabilité des tests avant réintégration des trois leçons AI Studio (SITE-004).** Dev est désormais [4f5f282](https://github.com/ben-edu/soria-academie-web/commit/4f5f2826f9783a0f8a9ca9ab180216f327e6c6d5), fast-forward sans force du dev restauré [3e0c8ca](https://github.com/ben-edu/soria-academie-web/commit/3e0c8caffb56606e710abedeb65a3d88ef338716) ; seuls deux tests browser ont changé. CI exacte sur branche feature : [Repository validation](https://github.com/ben-edu/soria-academie-web/actions/runs/51947349263), [BTS QA](https://github.com/ben-edu/soria-academie-web/actions/runs/51947349211), [browser QA](https://github.com/ben-edu/soria-academie-web/actions/runs/51947349243) success. Jenkins dev #6 success (statut GitHub exact) ; [Staging](https://staging.soria-academie.fr/deploy-version.txt) HTTP 200 sert précisément 4f5f2826f9783a0f8a9ca9ab180216f327e6c6d5, branch=dev, build=jenkins-soria-academie-web-dev-6. Production HTTP 200 toujours 2867e49d (#15). Audit : 21 routes staging HTTP 200 ; D01–D08, A01–A08 et IaC vérifiés en navigateur ; 65 tests unitaires passent, fichier A07 bloqué par dépendance `yaml` non déclarée (7/7 au diagnostic distinct avec js-yaml). Proposition : déclarer le parseur, rendre les tests unitaires reproductibles et les intégrer à CI, élargir les filtres browser aux sources leçons/composants/templates. Ne pas modifier sans accord. Les huit Ansible restent `draft: true`, promotion publique séparée. Préserver la [sauvegarde](https://github.com/ben-edu/soria-academie-web/tree/backup/dev-ai-studio-2026-12-25-19ca9f5) au SHA 19ca9f5 contenant les trois nouvelles leçons (non réintégrées). **Aucun push AI Studio direct sur dev/main**, aucun Force push ; importer dev sain après recette, isoler le lot, revue/CI/PR à dev. Main gelé 2867e49d.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 ; 8 cartes présentes sur dev restauré. Preuves détaillées et temps non exhaustifs. Browser QA complet réussi sur 4f5f282 ; pas de rejeu TP imposé. |
| IaC / Ansible A01–A08 | Le formateur déclare le 26/12 que les refontes sont achevées ; restauration exacte des sources au 25/12, huit ateliers vérifiés en navigateur ; publication publique non autorisée (drafts). A01/A02/A04 précédemment approuvées, A05 relecture différée ; aucune nouvelle recette VM ou approbation par leçon inventée. A05-13 demeure dernière preuve VM rapportée ; CP07–11 ouverts selon dossier. Budget 630 min indicatifs. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket d2e492b, staging rapporté, TP socat non confirmé. |
| Collaboration | SITE-004 : dev base canonique, lots AI Studio sur branche dédiée et PR revue ; ne pas effacer la sauvegarde. Aucun changement de Jenkinsfile, aucun déploiement main. |
| Conducteurs / VM | D04 approuvé détenu formateur, export invalide ; D05 privé approuvé et conservé, alignement ancien ; D06 non créé. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; suite et recette différées. PREP manuel CP07 achevé, base clonable non validée. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, preuve réelle, backups ; interventions VM ciblées et autorisées uniquement.
- PED-024 : futur cours bibliothèques/dépendances et matière Programming au backlog non prioritaire, aucune création autorisée.
- Gabarit, commandes simples, résultats interprétés, liens canoniques, couverture catalogue ; Terraform/intégration, promotion, kit Support, conducteurs et finitions distincts. Aucune publication production implicite.

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Atelier AI Studio](docs/pedagogy/AI_STUDIO_WORKSPACE.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md).
