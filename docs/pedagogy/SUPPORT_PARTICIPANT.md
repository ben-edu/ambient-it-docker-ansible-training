# Support participant — référentiel actif
15/12/2026. Support apprenant = parcours web complet des Matières SORIA, autonome pour les TP. Simulateurs facultatifs. Pas de PDF apprenant obligatoire. Le kit [VM Support](../architecture/VM_SUPPORT.md) est distinct et réservé au formateur ; aucun exercice ni lien apprenant vers ses scripts. [Version intégrale antérieure (preuves, livraisons et décisions historiques, non prescriptive)](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/35f5dd9626de3eb9d56d6979d1e99f9e08fcf5b2/docs/pedagogy/SUPPORT_PARTICIPANT.md).

Appliquer [PROJECT_RULES.md](../../PROJECT_RULES.md) et le [gabarit D04 apprenant](GABARIT_SUPPORT_APPRENANT.md) pour la conception ; [SCRIPT_FORMATEUR_RULES.md](SCRIPT_FORMATEUR_RULES.md) pour la sélection en classe. Aucun contenu web ne doit être retiré pour limiter la durée de la formation. Les durées ci-dessous sont indicatives, incluses dans les leçons, non mesurées. La V1 du script privé est construite avant chaque leçon de recette, testée pendant la manipulation puis révisée après preuves ; il doit préciser, pour chaque sous-section (y compris les détails repliables), ce qui est enseigné, résumé, sauté ou reporté, avec justification et repère de reprise.

## Modèle Docker central (13 vues)
URL : https://staging.soria-academie.fr/simulateurs/docker-installation-architecture/ ; huit leçons approuvées sur dev febf9d09, Jenkins #385. Les extensions restent en preview avant promotion explicite.

Complément transversal autorisé : leçon Linux [Namespaces et cgroups](https://staging.soria-academie.fr/cours/linux-utilisation-avancee/namespaces-cgroups/) (19 bis, preview ; correctif du test de navigation sur dev a3096351, Jenkins #402 et trois Actions success, SHA de staging vérifié), lien « Approfondir : Namespaces et cgroups (Linux) » dans l'inspecteur lors du clic Noyau Linux, vue architecture. Consultation facultative hors classe ; aucune nouvelle visite ni durée imposée au conducteur D02. Futur lien Kubernetes sur instruction distincte.

| Leçon Docker | Vue du modèle central (13 vues) | Retour |
|---|---|---|
| 1 Introduction | Aucun, schémas fixes | — |
| 2 Installation | architecture | #apres-simulation |
| 3 Conteneur | architecture noyau ; layers | #apres-modele-01 ; #apres-couches |
| 4 Images | build ; registry ; multi (inchangés) ; export interactif approuvé PED-010 : référence du gabarit, inspecteurs et comparateurs dans la leçon, trois visites du modèle central conservées | #apres-construction ; #apres-registre ; #apres-multi |
| 5 Stockage | layers ; volume ; bind ; nfs ; export Google AI Studio intégré sur staging le 17/12 (dev d965bf78, Jenkins #408), ateliers interactifs couche/volume/bind/NFS, comparaison et quiz ; quatre visites du modèle central conservées, PREP formateur repliée | #apres-layer ; #apres-volume ; #apres-bind ; #apres-nfs |
| 6 Réseaux | drivers ; dns ; architecture HTTP ; haproxy | #apres-drivers ; #apres-dns ; #apres-ports ; #apres-haproxy |
| 7 Compose | haproxy ; compose ; compose-data | #apres-compose-rappel ; #apres-compose-projet ; #apres-compose-data |
| 8 Préparation production | Aucun nouveau modèle, réutilisation des acquis | — |

Compose : modèle Kubernetes existant utilisable facultativement pour la comparaison conceptuelle, sans modification ; aucune simulation additionnelle obligatoire.

## Modèle Ansible V2 — occurrences actives
URL : https://staging.soria-academie.fr/simulateurs/ansible-architecture-inventaires/ ; trois vues/13 phases : cycle (6), composition (4), connections (3). Lien court, une seule visite si notions proches, retour à l'ancre appelante. Ne pas expliquer tout le modèle en une fois. Le modèle général ne configure pas le lab.

| Leçon / occurrence | Entrée exacte du modèle | Objectif et éléments à montrer uniquement | Point d'arrêt et retour | À différer | Durée indicative |
|---|---|---|---|---|---|
| Architecture et installation / architecture et connexions (une seule visite) | view=cycle&phase=1&from=ansible-install-architecture ; puis choisir connections et phase 2 dans le modèle | Cycle 1 : inventaire, demande, moteur, cibles, agentless/push. Connections 2 : comparer Linux et équipement réseau, lieu d'exécution et transport. | Passer directement de cycle 1 à connections 2 ; arrêter après cette comparaison, retour unique #apres-connexions. | Sélection des groupes, SSH détaillé, modules, comparaison d'état, résultats, rejeu, détails Windows/Cloud/Docker et collections. | 6 min indicatives, à réévaluer après recette |
| Inventaires, SSH et ciblage / sélection et connexion (une seule visite) | view=cycle&phase=2&from=ansible-inventory-ssh ; puis phase 3 | Comparer groupe web / toutes les cibles, hôtes exclus ; expliquer le plugin de connexion SSH et le départ du contrôleur vers les hôtes sélectionnés. Les noms du modèle sont génériques, pas ceux du TP. | Arrêter à la phase 3, retour #apres-ciblage | Exécution du module, état souhaité, résultats détaillés, idempotence, composition, autres transports. | 4 min indicatives |
| Commandes ad hoc, modules et facts / exécution du module | view=cycle&phase=4&from=ansible-modules-facts | Montrer le module exécuté sur les cibles Linux joignables avec Python, le rôle d'orchestration du contrôleur et les hôtes sélectionnés ; préciser que le modèle illustre une opération potentiellement modificatrice, tandis que le TP utilise principalement des lectures. | Arrêter à la phase 4, retour #apres-modules | Comparaison d'état, rejeu et idempotence, composition du playbook, résultats détaillés du cycle complet. | 3 min indicatives |
| Playbooks, tâches et idempotence / convergence et rejeu | view=cycle&phase=5&from=ansible-playbooks-idempotence ; puis phase 6 et rejeu | Montrer l'état réel/souhaité, comparaison, changed/ok et résultat du rejeu ; relier au répertoire demo.yml, distinguer simulation et preuve stat/recap. | Arrêter après le rejeu illustratif, retour #apres-idempotence | Composition avancée, variables, handlers, erreurs détaillées, autres transports. | 4 min indicatives |
| Variables, conditions, boucles et handlers / notification et handler | view=composition&phase=3&from=ansible-variables-handlers ; puis phase 4, comparer changement oui/non | Montrer tâche qui change ou reste inchangée, notify, notification en attente puis handler au flush, état du service ; expliquer que le modèle illustre template alors que le TP utilise copy. | Arrêter à la phase 4 après comparaison, retour #apres-handlers | Structure des rôles et rendu Jinja de fichiers (06), Vault et erreurs, autres transports. | 4 min indicatives |
| Templates et rôles / structure du rôle | view=composition&phase=2&from=ansible-templates-roles | Montrer rôle, defaults/variables, template, tâches et handlers comme structure ; relier aux fichiers soria_haproxy, distinguer rendu Jinja et exécution. | Arrêter à la phase 2, retour #apres-roles | Ne pas rejouer notification/handler (05) ; Vault et erreurs, autres transports. | 3 min indicatives |
| Automatisation Docker / moteur local | view=connections&phase=2&family=docker&from=ansible-docker-final | Montrer moteur Ansible, module sur contrôleur, API/socket et ressources Docker ; distinguer trafic HTTP sur bridge et API, pas de SSH dans Nginx. | Arrêter à la phase 2, retour #apres-api-docker | Ne pas rejouer le cycle SSH, les autres familles ni la composition ; vérifier par TP réel. | 3 min indicatives |

Leçon 07 — Vault et gestion des erreurs : aucune visite de modèle. V2 ne montre pas les chemins block/rescue/always ni le chiffrement ; la comparaison des deux chemins dans le cours et la manipulation recovery.yml sont plus pertinentes. Ne pas répéter les phases de cycle déjà traitées. Leçon 08 : occurrence Docker définie dans le tableau ; aucune nouvelle vue nécessaire.

## Suite
Introduction IaC V3 approuvée et publiée staging #386 : 8 séquences, 9 schémas, 10 explications dépliables, durée indicative 25 min, sans simulateur. La sélection détaillée des sous-sections pour le catalogue est distincte de cette matrice ; voir [IAC_ROADMAP.md](IAC_ROADMAP.md) et le contrat oral. Les anciennes matrices et conducteurs restent accessibles dans l'historique ci-dessus, pas comme instructions actives.


15/12/2026 — conducteur D03 V1 privé : noyau/runtime rappel ciblé (1 min), vue layers optionnelle (1 min sur avance réelle), preuve réelle A/B et cycle de vie prioritaire. Retours et phases contrôlés dans les sources, non revérifiés dans staging. Aucun changement de page ni de modèle.
