# HANDOFF — état actif au 22/12/2026

> Photographie de reprise, non journal historique. [PROJECT_RULES](PROJECT_RULES.md) · [ROADMAP](ROADMAP.md) · [journal](docs/governance/RECETTE_LOG.md) · [registre](docs/governance/DECISION_REGISTER.md).

## Point de reprise immédiat

**Attendre le retour A05-12 : contrôle conditionnel et rejeu final intégral.** A04 fa4216a approuvée (PED-035), pratique A05 seule autorisée. A05-02 : apt HAProxy installé proxy (2/1), A05-04 : copy config validée changed (3/1). A05-06 : deux curl externes sur 28083 renvoient web1 puis web2 ; recap démarrage non fourni. A05-07 : rappel template/Jinja au résultat HTTP confirmé. A05-09 : premier rejeu complet, les trois hôtes ok=6 changed=0, deux identités HTTP internes. A05-11 : évolution avec header variables-v2, copy changed et RUNNING HANDLER changed, proxy ok=7 changed=2 failed=0 unreachable=0, web1/web2 et header observés après flush. Pas de preuve zéro interruption. A05-12 : site.yml complet, ajouter proxy_expected_header et fail conditionnel sur chaque réponse (when: header différent ou absent), conserver haproxy.cfg/index.html.j2 ; exécuter ansible-playbook site.yml sans --limit, attendre copy ok, aucun handler, deux identités et bon header, fail skipped, recap sans échec ni changement de service/config (cache apt peut varier). Branche erreur non testée ; secours T05 restant. Attendre sortie avant fin pratique et accord de refonte. Explications essentielles complètes visibles, compléments cliquables ; CP07/08/09 ouverts ; pas de recette froide, durée mesurée, refonte A05, promotion, kit Support ou conducteur.

## État courant

| Élément | État vérifié / limite |
|---|---|
| Docker D01–D08 | Nouvelle version staging et validation pratique confirmées par le formateur le 21/12 : jalons clos, aucun rejeu imposé. Preuves détaillées et temps non exhaustifs ; ancien browser QA #115 non démontré résolu, suivi technique avant promotion seulement. D04/D05–D08 références adaptables ; Justify D04 à la dernière finition, garder le schéma (PED-013). |
| IaC / Ansible | A01/A02/A04 approuvées, A03 refondue dev d225e58 sans approbation explicite. A05 pratique en cours (PED-035), source historique maintenue jusqu'à refonte autorisée. A06–A08 inchangées. Budget 630 min, granularité libre ; durée A04 estimée seulement. |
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
