# HANDOFF — état actif au 26/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Prochaine action : obtenir l'accord du formateur sur le SHA exact de [PR site #103](https://github.com/ben-edu/soria-academie-web/pull/103), CI verte, avant intégration à dev.** SITE-006 : récupération externe autorisée et réalisée sur `feature/recover-ai-studio-lessons-2026-12-26`, candidate `4bafea4ffd7fde17e2019c6062138e123079f6a4` descendante du dev sain 4de69e3 ; 19 fichiers ciblés, 82 tests unitaires locaux (72 + 10), 12 sources Astro/MDX compilées isolément. CI : PR #103 : trois Actions success (51995574400, 51995574425, 51995574460), Jenkins PR-103 #2 success ; contrôles production/staging, 82 tests Node 22, publication 348 URL, browser Passerelle/K0/K1, Docker/Kubernetes/Ansible PASS. Trois Actions push success (51995567605, 51995567667, 51995567601).. Sources des deux ateliers restaurées (CSS Passerelle ajusté) depuis [backup 19ca9f5](https://github.com/ben-edu/soria-academie-web/tree/backup/dev-ai-studio-2026-12-25-19ca9f5), K0 enrichi sans remplacer le contenu existant ; Passerelle commune hors numérotation (8 Docker/13 K8), K2 inchangé. Dev/main/backup non modifiés par le lot. Aucun nouveau TP CloudShop ni recette VM. Après accord, CI verte et vérification du staging intégré seulement, créer une copie AI Studio propre et vérifier l'intégrité avec les originaux GitHub et les tests ; ne pas utiliser l'ancien espace incomplet ni lui transmettre le prompt de récupération désormais historique. [Protocole technique](docs/pedagogy/AI_STUDIO_TECHNICAL_PROTOCOL.md). Aucun push direct/Force push ; sauvegarde conservée.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 ; 8 cartes présentes sur dev restauré. Preuves détaillées et temps non exhaustifs. Browser QA complet réussi sur 4f5f282 ; pas de rejeu TP imposé. |
| IaC / Ansible A01–A08 | Le formateur déclare le 26/12 que les refontes sont achevées ; restauration exacte des sources au 25/12, huit ateliers vérifiés en navigateur ; publication publique non autorisée (drafts). A01/A02/A04 précédemment approuvées, A05 relecture différée ; aucune nouvelle recette VM ou approbation par leçon inventée. A05-13 demeure dernière preuve VM rapportée ; CP07–11 ouverts selon dossier. Budget 630 min indicatifs. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket d2e492b, staging rapporté, TP socat non confirmé. |
| Collaboration | SITE-004/005/006 : workspace AI Studio impropre à l’intégration selon son rapport ; récupération isolée autorisée, PR #103 non fusionnée. Aucun Fix global, aucun push direct. CI renforcée, sauvegarde conservée. |
| Conducteurs / VM | D04 approuvé détenu formateur, export invalide ; D05 privé approuvé et conservé, alignement ancien ; D06 non créé. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; suite et recette différées. PREP manuel CP07 achevé, base clonable non validée. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, preuve réelle, backups ; interventions VM ciblées et autorisées uniquement.
- PED-024 : futur cours bibliothèques/dépendances et matière Programming au backlog non prioritaire, aucune création autorisée.
- Gabarit, commandes simples, résultats interprétés, liens canoniques, couverture catalogue ; Terraform/intégration, promotion, kit Support, conducteurs et finitions distincts. Aucune publication production implicite.

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Atelier AI Studio](docs/pedagogy/AI_STUDIO_WORKSPACE.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md).
