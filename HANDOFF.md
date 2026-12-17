# HANDOFF — état actif au 17/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-018 — finaliser la reprise de Build.** Fusion `2867e49d0f35d76ca7d5dfe9f8f068e265638903` ([PR #100](https://github.com/ben-edu/soria-academie-web/pull/100)), historiques, FSRM, brouillons et prévisualisations préservés. Jenkins dev #409 ERROR après déploiement ; preuve HTTPS Lot 6 rejouée PASS, #410 success. Accord exact du formateur, main fast-forward ; branches identiques. Jenkins main #15 success ; SHA servi exact et huit leçons sans doublon contrôlés. QA navigateur main à confirmer. Prochaine étape AI Studio Settings > GitHub : Pull si liaison normale, sinon nouvel import du même dépôt main, Link repository uniquement sans écrasement ; remplacer les consignes, examiner diff de migration et aperçu. Jamais de Force push/ZIP courant. Confirmer suppression job IA Jenkins. D06 sur instruction ; kit VM en parallèle.

## État courant

| Élément | État vérifié / limite |
|---|---|
| PED-014 / atelier | ZIP privé et bootstrap ; 45 blobs exacts D04/D05 ; build non exécuté (cache npm absent). Remix privé créé, consignes vérifiées ; Loading code, import/export non démontrés. |
| PED-016 / simplification | PED-015 abandonnée sur décision formateur ; suppression des quatre fichiers candidats du dépôt technique. Job `SORIA-AI/soria-ai-design` rapporté créé, suppression Jenkins non vérifiée ; aucun worker dédié créé selon dernier état rapporté. Conserver `soria-gemini-api-key` et son dossier si nécessaire. Aucun appel API dédié. Import direct affiché ; Gemini rapporte migration de compatibilité terminée, aperçu et diff non contrôlés ; GitHub compte visible, More options ne propose que Force push main (interdit) ; source importée à vérifier, sync non établie ; PED-018 remplace le choix de dev par défaut. GitHub main est la branche par défaut ; indicateur protected=false pour main et dev, protections à examiner avant liaison directe. Le ZIP n'est pas souhaité comme flux courant. Managed Agents retirés du plan actif ; runtime IA au backlog distinct. |
| Séquence | D05 terminé. D06 → D07 → D08 après atelier (ou repli), une leçon à la fois sur instruction ; D06 non refondu par AI Studio ; D05 est la référence scénarisée (rectification formateur). PED-017 : liberté graphique, scénario utile, résultat et objectif en fin de petite séquence ; consignes approuvées et placées en Custom instructions selon retour formateur ; texte corrigé à remplacer. Nouveaux conducteurs différés jusqu'à stabilisation des supports ; D06 conducteur non créé. Refonte D01–D03 après D08 ; Justify D04 à la dernière finition, conserver schéma (PED-013). |
| D04 | Export approuvé fond/forme (PED-010), dev 68c1f809, Jenkins #407 et trois Actions success ; staging contrôlé. TP réussi rapporté le 16/12, preuves détaillées CP02/T02 et temps absents. Conducteur détenu par formateur, produit avec ChatGPT ; alignement exact non vérifié. |
| D05 / CP03 | ZIP intégré PR #99, dev d965bf78, Jenkins #408 success, staging SHA/rendu contrôlés. R03 fichier neuf bind RW + contrôle hôte ; R08 précontrôle NFS et PREP distinct. TP et support web déclarés terminés 17/12 ; preuves détaillées CP03/R03/R08/PREP NFS et temps non transmis, pas de rejeu imposé. Conducteur Google AI Studio approuvé selon formateur ; HTML et sources récupérés en privé, alignement exact ouvert. |
| Parcours Docker/Ansible | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. CP00 A préparée rapportée, base clonable non validée. D02 V1/D03 V2 cours/TP/conducteur OK rapportés sans preuves détaillées. CHECK CP01 réel ouvert ; R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : candidats CHECK/REPAIR/RESTORE ; CI 17/12, 10 contrôles Bash et 42 simulations OK. PREP NFS plan/procédure manuelle, autres RESTORE manuels. Développement, recette réelle VM et PREP à froid à poursuivre en parallèle de la conception apprenant ; pas de mutation avant autorisation.
- [Gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) et critères catalogue ; préserver routes, IDs, simulateurs, preuves et séparation formateur. Réconciliation PED-018 publiée ; conserver les garde-fous de publication.
- Préserver VM B, CloudShop, NFS, cibles historiques ; sauvegarde preuves puis retour CP00/clone. Correctif IaC avant finalisation selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Détails et historique dans le journal ; ne pas suivre ses anciennes reprises.
