# HANDOFF — état actif au 22/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Attendre le résultat de la réparation réelle par `ansible-playbook site.yml` (A04-11), sans --check.** Instruction du 22/12 : terminer A04 avant sa refonte, sans changer le site maintenant (PED-032). A01 et A02 approuvées ; A03 livrée sur dev [d225e58](https://github.com/ben-edu/soria-academie-web/commit/d225e581c8eaeb1d0a65554af521bbcf13b50012), contrôle staging/CI positif, approbation explicite non reçue. A04-09 : service et URI ok sur deux backends, chacun ok=6 changed=0, aucun échec. A04-10 : prévisualisation après dérive contrôlée proposée, retour formateur : Démarrer Nginx changed web1, ok web2 ; URI skipping sur les deux ; recap web1 ok=4 changed=1 skipped=2, web2 ok=4 changed=0 skipped=2, zéro échec/injoignable. Prédiction conforme ; sortie d'arrêt non fournie, aucune réparation ni HTTP nouveau attesté. Enlever --check, exécuter même site.yml, attendre recap et tâche service/URI ; attendu web1 changed au démarrage, web2 ok, HTTP ok sur les deux, ok=6 chacun ; cache APT peut évoluer. Restaurer web1 maintenant, ne pas laisser arrêté. PED-033 fichiers complets. Ensuite expliquer convergence et rejeu, HAProxy et critères CP08 à traiter selon périmètre à arbitrer ; pas de recette à froid, pas d'acceptation implicite du découpage. Pas de script Support, conducteur, changement profil ni réinitialisation.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | A01 et A02 approuvées le 22/12 ; A03 refondue au dev [d225e58](https://github.com/ben-edu/soria-academie-web/commit/d225e581c8eaeb1d0a65554af521bbcf13b50012), attente d'approbation explicite ; A04–A08 inchangés sur le web. Revue pratique A04 reprise par instruction formateur, HTTP local des deux backends attesté ; découpage global et budget 630 min restent indicatifs. |
| Linux/Réseaux | Six compléments recensés ; Unix Socket refondu via AI Studio et déployé selon formateur. Commit [d2e492b](https://github.com/ben-edu/soria-academie-web/commit/d2e492b8e3b95a447fd4b1e41494bd6ad1fa6f24), MDX + atelier Astro + logique/test vérifiés ; Actions #724/#193 success, TP socat non confirmé. |
| Collaboration | ChatGPT et AI Studio selon lots ; GitHub dev canonique, pull AI Studio effectué régulièrement par le formateur. Main 2867e49d inchangé ; contrôles PED-019 avant push, pas d'écrasement. Pilote dédié abandonné, credential Gemini conservé. |
| Conducteurs | D04 approuvé détenu par formateur, export reçu invalide (Cookie check) ; D05 privé approuvé et conservé, alignement ancien. D06 non créé ; tous à refondre après validation Docker ET Ansible, préférence AI Studio depuis zéro non définitive. |
| VM | CP00 A préparée rapportée, base clonable non validée. Kit CHECK/REPAIR/RESTORE : 10 contrôles Bash et 42 simulations OK le 17/12 ; reste du développement, PREP NFS et recette du kit différés après revue Ansible ; PREP manuel CP07 achevé ; outils reportés selon PED-028. |

## Gardes / travaux distincts

- Préserver VM B, CloudShop, NFS, cibles historiques ; interventions VM ciblées et autorisées uniquement. Sauvegarder preuves avant retour CP00/clone. Distinguer preuves, validation formateur et tests.
- PED-024 : futur cours bibliothèques/dépendances au backlog non prioritaire, matière Programming envisagée à arbitrer ultérieurement ; aucune création ni modification du site autorisée.
- Gabarit, commandes simples, résultats interprétés et liens canoniques ; contenu suffisant pour catalogue/TP ; granularité Ansible libre selon PED-026 ; Terraform/intégration, promotion et finitions séparés. Pas de nouveau conducteur ou autre script de support pendant la revue, sauf protection indispensable autorisée et préparation manuelle CP07 achevée, outils reportés (PED-028).

## Références de reprise

[Dossier de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md) · [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md) · [Gabarit](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md) · [Matrice](docs/pedagogy/SUPPORT_PARTICIPANT.md) · [Critères R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md) · [Contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md).
