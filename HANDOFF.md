# HANDOFF — état actif au 17/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**PED-014 — mettre en place l'atelier permanent privé SORIA dans Google AI Studio, outil facultatif de conception du projet existant.** Base portable préparée (45 fichiers Git exacts D04/D05 et contrats, D02/D03 privés séparés, bootstrap texte). Atelier Google « SORIA — Atelier de conception permanent » créé par remix D05, consignes enregistrées et relues. Code bloqué sur Loading code : import/export ouverts. Reprendre quand accessible ou via ZIP local. D05 conducteur récupéré, D04 détenu par formateur, conducteur D06 non créé, confirmé par le formateur. Ne pas modifier/deployer le site, créer d'API IA, engager de frais ni intervenir sur VM. Après vérification de l'atelier : reprendre CHECK VM réel sans mutation, puis D06 sur instruction. D05 reste déclaré terminé. [Protocole atelier](docs/pedagogy/AI_STUDIO_WORKSPACE.md).

## État courant

| Élément | État vérifié / limite |
|---|---|
| PED-014 / atelier | Décision 17/12 ; ZIP privé et bootstrap enregistrés, 45 blobs vérifiés ; build non exécuté (cache npm absent). Compte connecté, création du remix confirmée ; instructions permanentes vérifiées. Code/preview du remix indisponibles, pas d’import exact ni export vérifiés ; pas de projet autonome/public. IA runtime future au backlog, aucun changement site. |
| Priorité PED-011 | D05 terminé ; D06 → D07 → D08 après l'atelier et la validation kit, une leçon après l'autre ; refonte des anciennes leçons D01–D03 conservée au backlog après D08 ; Justify des paragraphes D04 reporté à la toute dernière finition graphique, aucune modification maintenant (PED-013). |
| D04 | Export Google validé fond/forme (PED-010), dev 68c1f80953e893a4a8bb68366cc67dc2fe34a0c0, Jenkins #407 et trois Actions success ; staging contrôlé, fidélité confirmée. TP et commandes réussis selon validation pratique formateur du 16/12 ; sorties détaillées, versions, critères CP02/T02 et temps non transmis, pas de PASS intégral documenté. Conducteur D04 détenu par le formateur et produit antérieurement avec ChatGPT selon son retour ; alignement exact avec le nouveau D04 non vérifié ; passage à D05 autorisé. |
| D05 / CP03 | ZIP reçu et intégré (PR #99, head 8d6ab78c, dev d965bf78). Jenkins dev #408 success, staging SHA exact et rendu hydraté contrôlés. R03 : création fichier neuf bind RW et contrôle hôte ajoutés ; R08 : contrôle préalable NFS et référence PREP formateur explicitement distincts. D05 déclaré terminé, tests effectués selon le formateur le 17/12 ; sorties détaillées CP03/R03/R08 et preuve spécifique PREP NFS non transmises. Ne pas imposer de rejeu du cours. Le 17/12, le formateur confirme que le Script Formateur D05 a été créé avec Google AI Studio et approuvé (première déclaration le 16/12) ; HTML autonome et sources formateur retrouvés dans le projet original Google ; sauvegarde privée, version/alignement avec le cours staging restant à comparer ; temps et preuves non communiqués. Aucun contenu privé publié. Support web D05 accepté comme terminé par le formateur. |
| Parcours Docker/Ansible | Huit leçons de chaque parcours conçues en staging ; A08 relecture distincte non confirmée. CP00 A préparée rapportée, base clonable non validée. D02 V1 / D03 V2 cours/TP/conducteur OK rapportés sans sorties ni temps détaillés. CHECK CP01 réel ouvert ; R04 et autres R/T aux CP concernés. |

## Gardes / travaux distincts

- Kit VM Support : CHECK/REPAIR/RESTORE candidats ; CI 17/12 : 10 vérifications Bash, 42 simulations OK. PREP NFS plan et procédure manuelle, autres RESTORE manuels. Validation réelle VM et PREP à froid ouvertes, temporairement reportées pendant l'atelier ; pas d'action mutatrice avant validation. Voir inventaire du kit.

- Suivre le [gabarit D04](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md) et le [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) ; recetter chaque TP, ne pas inventer durées ou preuves. Garder cadre SORIA, IDs, routes et simulateurs ; dev/staging ciblé, main gelé.
- Préserver VM B, CloudShop, NFS, cibles historiques et modèle approuvé. Pas de purge ni nouvelle remise à zéro ; retour CP00/clone après sauvegarde preuves et validation.
- Correctif de présentation IaC avant finalisation selon [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) ; Terraform/intégration et promotion distincts.

## Références de reprise

[Critères CP03 / R03 / R08](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [VM Support](docs/architecture/VM_SUPPORT.md) · [Matrice simulateurs](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [D05 staging](https://staging.soria-academie.fr/cours/conteneurs-docker/04-stockage/). Historique et éléments de preuve dans le journal ; ne pas en reprendre d'anciens ordres.
