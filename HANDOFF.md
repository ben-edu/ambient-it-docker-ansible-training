# HANDOFF — état actif au 26/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Prochaine action : obtenir l'accord du formateur pour récupérer les trois supports directement depuis la sauvegarde, sur une branche de lot isolée issue de dev sain, avant tout nouvel import AI Studio.** Dev [4de69e3](https://github.com/ben-edu/soria-academie-web/commit/4de69e35e11a435ab7fa35a9ab68da4bdd2e41f8) inchangé, trois Actions success (51950295667/675/688), main 2867e49d inchangé. Le diagnostic AI Studio transmis rapporte perte locale des trois nouveautés, absence de .git/accès aux sources privées, six fichiers recréés hors demande, artefacts et zéro test. L'API GitHub confirme les 15 fichiers de tests (72 tests au dernier contrôle), la leçon FSRM sous src/content/lessons/windows/04b-gerer-quotas-alertes-fsrm.mdx, les routes src/pages/projet.astro et src/pages/projet/[slug].astro, et les six originaux. Ne pas créer src/pages/projet/index.astro (absent de dev). Les neuf sources nouvelles/retouchées des trois travaux existent dans la [sauvegarde 19ca9f5](https://github.com/ben-edu/soria-academie-web/tree/backup/dev-ai-studio-2026-12-25-19ca9f5). Écarter le workspace AI Studio de l'intégration, aucun Fix, nouveau Pull ou Push dans cet espace. Le formateur précise : Passerelle commune Docker/Kubernetes, indépendante et non numérotée, conserver 8/13 leçons ; aucune action/raccord sur K2 (le parcours Kubernetes sera refondu progressivement dans un autre flux). [Prompt de récupération révisé](docs/pedagogy/AI_STUDIO_RECOVERY_PROMPT_2026-12-26.md), [protocole](docs/pedagogy/AI_STUDIO_TECHNICAL_PROTOCOL.md). Proposition externe non exécutée, autorisation distincte requise ; revue/CI/PR avant dev ; nouvel import après base validée. Backup et main conservés, Ansible brouillons.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 ; 8 cartes présentes sur dev restauré. Preuves détaillées et temps non exhaustifs. Browser QA complet réussi sur 4f5f282 ; pas de rejeu TP imposé. |
| IaC / Ansible A01–A08 | Le formateur déclare le 26/12 que les refontes sont achevées ; restauration exacte des sources au 25/12, huit ateliers vérifiés en navigateur ; publication publique non autorisée (drafts). A01/A02/A04 précédemment approuvées, A05 relecture différée ; aucune nouvelle recette VM ou approbation par leçon inventée. A05-13 demeure dernière preuve VM rapportée ; CP07–11 ouverts selon dossier. Budget 630 min indicatifs. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket d2e492b, staging rapporté, TP socat non confirmé. |
| Collaboration | SITE-004/005 : workspace AI Studio impropre à l’intégration selon son rapport ; réintégration externe proposée, non autorisée. Aucun Fix global, aucun push direct. CI renforcée, sauvegarde conservée. |
| Conducteurs / VM | D04 approuvé détenu formateur, export invalide ; D05 privé approuvé et conservé, alignement ancien ; D06 non créé. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; suite et recette différées. PREP manuel CP07 achevé, base clonable non validée. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, preuve réelle, backups ; interventions VM ciblées et autorisées uniquement.
- PED-024 : futur cours bibliothèques/dépendances et matière Programming au backlog non prioritaire, aucune création autorisée.
- Gabarit, commandes simples, résultats interprétés, liens canoniques, couverture catalogue ; Terraform/intégration, promotion, kit Support, conducteurs et finitions distincts. Aucune publication production implicite.

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Atelier AI Studio](docs/pedagogy/AI_STUDIO_WORKSPACE.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md).
