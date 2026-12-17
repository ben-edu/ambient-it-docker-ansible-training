# HANDOFF — état actif au 17/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-016/017 — enregistrer les [consignes permanentes approuvées](docs/pedagogy/AI_STUDIO_INSTRUCTIONS.md) dans Build et choisir le transfert non productif (export/patch recommandé immédiatement, ou liaison sûre si démontrée).** L'interface ne propose que Force push main ou nouveau dépôt : ne pas écraser main. Vérifier source dev exacte, récupérer le candidat D06, relire le diff de compatibilité et faire un essai ciblé CI/staging ; aucun nouveau dépôt créé sans décision. Confirmer suppression du job dédié Jenkins avant push. En parallèle kit VM Support ; D07 après D06 sur instruction.

## État courant

| Élément | État vérifié / limite |
|---|---|
| PED-014 / atelier | ZIP privé et bootstrap ; 45 blobs exacts D04/D05 ; build non exécuté (cache npm absent). Remix privé créé, consignes vérifiées ; Loading code, import/export non démontrés. |
| PED-016 / simplification | PED-015 abandonnée sur décision formateur ; suppression des quatre fichiers candidats du dépôt technique. Job `SORIA-AI/soria-ai-design` rapporté créé, suppression Jenkins non vérifiée ; aucun worker dédié créé selon dernier état rapporté. Conserver `soria-gemini-api-key` et son dossier si nécessaire. Aucun appel API dédié. Import direct affiché ; Gemini rapporte migration de compatibilité terminée, aperçu et diff non contrôlés ; GitHub compte visible, More options ne propose que Force push main (interdit) ; source importée à vérifier, sync non établie. Managed Agents retirés du plan actif ; runtime IA au backlog distinct. |
| Séquence | D05 terminé. D06 → D07 → D08 après atelier (ou repli), une leçon à la fois sur instruction ; scénario D06 rapporté, source exacte non reçue. PED-017 : liberté graphique, scénario utile, résultat et objectif en fin de petite séquence ; consignes approuvées par le formateur le 17/12, pas encore enregistrées dans Build. Nouveaux conducteurs différés jusqu'à stabilisation des supports ; D06 conducteur non créé. Refonte D01–D03 après D08 ; Justify D04 à la dernière finition, conserver schéma (PED-013). |
| D04 | Export approuvé fond/forme (PED-010), dev 68c1f809, Jenkins #407 et trois Actions success ; staging contrôlé. TP réussi rapporté le 16/12, preuves détaillées CP02/T02 et temps absents. Conducteur détenu par formateur, produit avec ChatGPT ; alignement exact non vérifié. |
| D05 / CP03 | ZIP intégré PR #99, dev d965bf78, Jenkins #408 success, staging SHA/rendu contrôlés. R03 fichier neuf bind RW + contrôle hôte ; R08 précontrôle NFS et PREP distinct. TP et support web déclarés terminés 17/12 ; preuves détaillées CP03/R03/R08/PREP NFS et temps non transmis, pas de rejeu imposé. Conducteur Google AI Studio approuvé selon formateur ; HTML et sources récupérés en privé, alignement exact ouvert. |
| Parcours Docker/Ansible | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. CP00 A préparée rapportée, base clonable non validée. D02 V1/D03 V2 cours/TP/conducteur OK rapportés sans preuves détaillées. CHECK CP01 réel ouvert ; R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : candidats CHECK/REPAIR/RESTORE ; CI 17/12, 10 contrôles Bash et 42 simulations OK. PREP NFS plan/procédure manuelle, autres RESTORE manuels. Développement, recette réelle VM et PREP à froid à poursuivre en parallèle de la conception apprenant ; pas de mutation avant autorisation.
- [Gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) et critères catalogue ; préserver routes, IDs, simulateurs, preuves et séparation formateur. Dev/staging ciblés, main site gelé.
- Préserver VM B, CloudShop, NFS, cibles historiques ; sauvegarde preuves puis retour CP00/clone. Correctif IaC avant finalisation selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Détails et historique dans le journal ; ne pas suivre ses anciennes reprises.
