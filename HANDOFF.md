# HANDOFF — état actif au 26/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Prochaine action : le formateur effectue uniquement le pull de dev propre dans Google AI Studio et confirme la révision, sans push.** Dev [4de69e3](https://github.com/ben-edu/soria-academie-web/commit/4de69e35e11a435ab7fa35a9ab68da4bdd2e41f8), PR [#102](https://github.com/ben-edu/soria-academie-web/pull/102) fusionnée par fast-forward exact de 4f5f282, sans force. SITE-005 : deux dépendances de test verrouillées (`tsx` 4.23.15, `yaml` 2.9.1), `npm test` 72/72 sur Node 22.12.0, `prebuild` bloquant ; browser CI sans filtre de chemins. 3 Actions push et 3 Actions PR success, Jenkins PR-102/1 success. Jenkins dev #7 success et [Staging](https://staging.soria-academie.fr/deploy-version.txt) HTTP 200 : SHA exact 4de69e35e11a435ab7fa35a9ab68da4bdd2e41f8 ; smoke HTTP 200 catalogue Docker huit cartes, A08 et formulaire Contact. Production 2867e49d (#15) inchangée. CI dev repository 51950295667 et BTS 51950295675 success, browser dev 51950295688 en cours au relevé (même SHA browser réussi sur feature et PR). Quatre fichiers techniques seulement, aucune leçon modifiée. Les huit Ansible restent `draft: true`, promotion publique séparée. Préserver la [sauvegarde](https://github.com/ben-edu/soria-academie-web/tree/backup/dev-ai-studio-2026-12-25-19ca9f5) au SHA 19ca9f5 qui contient les trois nouvelles leçons (non réintégrées). Le formateur rapporte que son AI Studio pousse directement vers dev. La prochaine étape après pull confirmé sera le protocole anti-écrasement exclusivement technique demandé (pas de consignes de conception ou pédagogie), compatibilité SITE-004 à arbitrer avant tout push. Ne pas supprimer la sauvegarde avant réintégration complète vérifiée et décision distincte ; jamais de force push. Main gelé 2867e49d.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 ; 8 cartes présentes sur dev restauré. Preuves détaillées et temps non exhaustifs. Browser QA complet réussi sur 4f5f282 ; pas de rejeu TP imposé. |
| IaC / Ansible A01–A08 | Le formateur déclare le 26/12 que les refontes sont achevées ; restauration exacte des sources au 25/12, huit ateliers vérifiés en navigateur ; publication publique non autorisée (drafts). A01/A02/A04 précédemment approuvées, A05 relecture différée ; aucune nouvelle recette VM ou approbation par leçon inventée. A05-13 demeure dernière preuve VM rapportée ; CP07–11 ouverts selon dossier. Budget 630 min indicatifs. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket d2e492b, staging rapporté, TP socat non confirmé. |
| Collaboration | SITE-004/005 : dev canonique, pull seul ; contrainte AI Studio directe dev à traiter avant tout push ; ne pas effacer la sauvegarde. CI renforcée, Jenkinsfile et main inchangés. |
| Conducteurs / VM | D04 approuvé détenu formateur, export invalide ; D05 privé approuvé et conservé, alignement ancien ; D06 non créé. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; suite et recette différées. PREP manuel CP07 achevé, base clonable non validée. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, preuve réelle, backups ; interventions VM ciblées et autorisées uniquement.
- PED-024 : futur cours bibliothèques/dépendances et matière Programming au backlog non prioritaire, aucune création autorisée.
- Gabarit, commandes simples, résultats interprétés, liens canoniques, couverture catalogue ; Terraform/intégration, promotion, kit Support, conducteurs et finitions distincts. Aucune publication production implicite.

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Atelier AI Studio](docs/pedagogy/AI_STUDIO_WORKSPACE.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md).
