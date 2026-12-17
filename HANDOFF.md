# HANDOFF — état actif au 17/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-015 — préparer le dossier Jenkins isolé et le coffre de clé Gemini.** Le formateur rapporte la création de la clé ; conditions d'usage déclarées autorisées, facturation potentielle, aucun plafond de dépense fixé. Jenkins présente un écran de connexion : authentification formateur requise. Après création du dossier, le formateur saisira la clé directement dans Credentials, jamais en chat. Aucun appel potentiellement facturable avant accord explicite sur le plafond ; commencer à blanc. [Protocole atelier](docs/pedagogy/AI_STUDIO_WORKSPACE.md#automatisation-standard-via-jenkins--ped-015).

## État courant

| Élément | État vérifié / limite |
|---|---|
| PED-014 / atelier | ZIP privé et bootstrap ; 45 blobs exacts D04/D05 ; build non exécuté (cache npm absent). Remix privé créé, consignes vérifiées ; Loading code, import/export non démontrés. |
| PED-015 / API | Clé créée selon le formateur, non vérifiée ni stockée dans Jenkins ; aucun appel API ni job créé. Dernière demande D06 en erreur de quota Build ; cause du blocage remix/ZIP non établie. Managed Agents Preview à évaluer ; runtime IA au backlog. |
| Séquence | D05 terminé. D06 → D07 → D08 après atelier (ou repli) et recette kit, une leçon à la fois sur instruction. Conducteur D06 non créé, confirmé formateur. Refonte D01–D03 après D08 ; Justify D04 à la dernière finition, conserver schéma (PED-013). |
| D04 | Export approuvé fond/forme (PED-010), dev 68c1f809, Jenkins #407 et trois Actions success ; staging contrôlé. TP réussi rapporté le 16/12, preuves détaillées CP02/T02 et temps absents. Conducteur détenu par formateur, produit avec ChatGPT ; alignement exact non vérifié. |
| D05 / CP03 | ZIP intégré PR #99, dev d965bf78, Jenkins #408 success, staging SHA/rendu contrôlés. R03 fichier neuf bind RW + contrôle hôte ; R08 précontrôle NFS et PREP distinct. TP et support web déclarés terminés 17/12 ; preuves détaillées CP03/R03/R08/PREP NFS et temps non transmis, pas de rejeu imposé. Conducteur Google AI Studio approuvé selon formateur ; HTML et sources récupérés en privé, alignement exact ouvert. |
| Parcours Docker/Ansible | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. CP00 A préparée rapportée, base clonable non validée. D02 V1/D03 V2 cours/TP/conducteur OK rapportés sans preuves détaillées. CHECK CP01 réel ouvert ; R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : candidats CHECK/REPAIR/RESTORE ; CI 17/12, 10 contrôles Bash et 42 simulations OK. PREP NFS plan/procédure manuelle, autres RESTORE manuels. Recette réelle VM et PREP à froid ouvertes ; pas de mutation avant autorisation.
- [Gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) et critères catalogue ; préserver routes, IDs, simulateurs, preuves et séparation formateur. Dev/staging ciblés, main site gelé.
- Préserver VM B, CloudShop, NFS, cibles historiques ; sauvegarde preuves puis retour CP00/clone. Correctif IaC avant finalisation selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Détails et historique dans le journal ; ne pas suivre ses anciennes reprises.
