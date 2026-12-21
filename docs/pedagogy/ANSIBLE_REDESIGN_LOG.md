# Revue-apprentissage et suivi de refonte — Ansible

**PED-022 / PED-023 — ouvert le 21/12/2026.** Dossier de travail vivant du parcours Ansible 1–8, maintenu au fil de l'apprentissage guidé du formateur. Ce document contient les observations et décisions de refonte par leçon, pas un nouveau support apprenant, ni un conducteur, ni une instruction de publication. Autorités : [PROJECT_RULES](../../PROJECT_RULES.md), [gabarit apprenant](GABARIT_SUPPORT_APPRENANT.md), [IAC_ROADMAP](IAC_ROADMAP.md), [catalogue](../requirements/CATALOGUE.md), [matrice](SUPPORT_PARTICIPANT.md) et [critères R/T/CP](REVUE_INTERMEDIAIRE.md). Ces textes prévalent ; les règles ci-dessous en résument l'application au parcours.

## Socle de conception et méthode

- Partir du besoin concret et de la situation de travail, éventuellement d'un scénario. Montrer ce que l'on veut résoudre avant l'outil ; introduire la notion, le fichier ou l'option au moment où elle devient utile. D04–D08 : références de qualité, pas de mise en page imposée.
- Lorsqu'une notion apparaît trop tôt, fournir le strict nécessaire pour comprendre la séquence et annoncer en une phrase à quel moment/quelle manipulation elle sera approfondie. Honorer ce renvoi dans la suite ; ne pas créer un préambule théorique ni une promesse sans suite. Exemple : agentless ne signifie pas absence de prérequis, qui seront précisés lorsqu'on prépare et contacte les cibles.
- Une manipulation cohérente par bloc, commande lisible et copiable, action et raison avant, résultat attendu, observation et interprétation après. Distinguer preuves réelles, résultats attendus et simulations ; expliquer les arguments utiles, compléments facultatifs repliables, préserver les protections.
- Rendre explicite le résultat et l'objectif atteint quand la petite séquence s'achève, sans titre répétitif imposé. Schémas et interactions ciblés, accessibles, avant/après lorsque pertinent ; conserver l'identité SORIA, l'intégration Astro, le rail Parcours TP et les retours du modèle central utiles. Utiliser les liens aux cours canoniques existants plutôt que réécrire leurs concepts.
- Support apprenant en français, clair et concis, autonome pour le TP ; explication orale approfondie réservée au futur conducteur. Ne pas réduire le catalogue ni imposer du temps de classe supplémentaire ; préserver les deux profils de cibles, la sécurité, les IDs, routes et publication en brouillon. Terraform hors périmètre.
- Enseigner en persan au formateur à partir du code actuel, une petite séquence à la fois. Après chaque retour, enregistrer ici ses décisions et suggestions, les constats et propositions de ChatGPT, leurs repères et les critères de réussite. Conserver les parties satisfaisantes. À la fin de **la leçon entière**, relire ce dossier et les sources actualisées, résoudre les propositions restantes avec le formateur, puis effectuer une refonte cohérente seulement si nécessaire ; pas de changements web fragmentaires au fil des commentaires. Exceptions : correction bloquante ou de sécurité explicitement autorisée pendant la recette.
- ChatGPT ou AI Studio selon lot ; dev canonique, pull AI Studio par le formateur, contrôle de diff/ascendance et des autorités site avant modification. Vérifier TP, tests, build, rendu desktop/mobile, staging et approbation ; noter SHA de livraison et statut réel. Aucune promotion main implicite, aucun nouveau conducteur ni achèvement du kit VM avant validation des deux parcours (PED-022).

## Statuts et suivi

**VALIDÉ À INTÉGRER** : décision pédagogique confirmée, non encore implémentée. **À ÉPROUVER** : suggestion à tester ou préciser durant l'apprentissage. **CONSERVER** : élément existant jugé satisfaisant. **INTÉGRÉ** : source modifiée et SHA constaté ; indiquer indépendamment les tests, livraison staging et approbation. **CLOS / SANS CHANGEMENT** : décision ou séquence revue et résultat enregistré. Ces statuts de refonte ne constituent pas une recette VM.

| Leçon | État de la revue | Refonte / livraison |
|---|---|---|
| A01 — Architecture et installation | En cours ; ouverture acceptée, inspection du contrôleur à venir | Accumulation des notes, aucun changement web |
| A02 — Inventaires, SSH et ciblage | À commencer après A01 | Non décidée |
| A03 — Commandes ad hoc, modules et facts | À commencer | Non décidée |
| A04 — Playbooks, tâches et idempotence | À commencer | Non décidée |
| A05 — Variables, conditions, boucles et handlers | À commencer | Non décidée |
| A06 — Templates et rôles | À commencer | Non décidée |
| A07 — Vault et gestion des erreurs | À commencer | Non décidée |
| A08 — Automatisation Docker | À commencer | Non décidée |

## A01 — Architecture et installation

[Page staging](https://staging.soria-academie.fr/cours/infrastructure-as-code/ansible-architecture-installation/) · [Composant source au SHA d2e492b](https://github.com/ben-edu/soria-academie-web/blob/d2e492b8e3b95a447fd4b1e41494bd6ad1fa6f24/src/components/AnsibleInstallWorkshop.astro) · [leçon MDX](https://github.com/ben-edu/soria-academie-web/blob/d2e492b8e3b95a447fd4b1e41494bd6ad1fa6f24/src/content/lessons/ansible-01-architecture-installation.mdx). Relire la tête avant refonte ; source de comparaison fixée au 21/12.

| ID / repère | Statut | Décision, suggestion ou constat | Critère de refonte |
|---|---|---|---|
| A01-01 — Ouverture et étape 01 | VALIDÉ À INTÉGRER (formateur, 21/12) | Le départ actuel « où installer Ansible ? » suppose trop tôt que l'apprenant en connaît le besoin. Ouvrir par le cas concret : préparer proxy HAProxy et deux serveurs web1/web2 Nginx ; réglages répétés manuellement par SSH, difficultés à les maintenir identiques à plus grande échelle. Introduire alors l'automatisation depuis une machine d'administration : Control Node, Managed Nodes, push, SSH dans ce scénario. | Scénario architectural clair et concis, contraste manuel/centralisé ; ne pas imposer de visuel précis si une meilleure représentation convient. Expliquer pourquoi Ansible avant où l'installer. Préserver la suite des TP et le modèle central. |
| A01-02 — Agentless, notion introduite dans l'ouverture | VALIDÉ À INTÉGRER (formateur, 21/12) | Absence d'agent Ansible permanent sur les cibles, non absence de prérequis. Annoncer que SSH, accès autorisés, Python pour les modules Linux usuels et vérification des cibles seront expliqués au moment pertinent ; notamment pendant la préparation des cibles en A02, sans détailler maintenant. | Renvoi bref, concret, sans faux absolu ; vérifier que la suite tient cette promesse. Aucun agent à installer systématiquement sur les cibles. |
| A01-03 — Ordonnancement après l'ouverture | À ÉPROUVER (suggestion du formateur, 21/12 ; approche retenue pour la prochaine séquence guidée) | Éviter d'enchaîner immédiatement sur des définitions d'inventaire, module et playbook hors manipulation. Choisir le Control Node, inspecter l'hôte, préparer l'installation puis le test local ; introduire le module et le ciblage au premier usage. Inventaire réel et SSH des cibles en A02, commandes ad hoc/facts plus loin, playbooks en A04 ; rappel succinct seulement si utile. | Les notions essentielles restent couvertes, au moment où elles ont un rôle observable. Ne pas décider de supprimer la section interactive « Où s'exécute réellement un module ? » avant d'avoir examiné sa valeur ; conserver ou déplacer son contenu utile. |
| A01-04 — Inspection avant installation (étape 03 actuelle) | À ÉPROUVER (prochaine séquence) | Sur la VM Ubuntu déjà utilisée pour Docker dans le profil mono-VM, le système hôte est le Control Node ; Ansible natif, futures cibles conteneurisées en A02. L'autre profil utilise des hôtes Linux indépendants. Vérifier d'abord OS, Python et présence des commandes ansible/pipx ; expliquer chaque contrôle, aucune modification à ce stade. | Séparer les contrôles selon leur but ; ne pas écraser une installation existante. Recueillir les sorties avant de choisir la procédure/version, vérifier la compatibilité officielle. Présence de Docker non requise pour installer Ansible sur le contrôleur. |

**État de la séquence :** inspection du contrôleur proposée ; sorties et remarques du formateur non encore reçues. Le point de reprise unique est dans HANDOFF. Aucune recette ni refonte A01 déclarée achevée ; aucune commande de modification exécutée par l'assistant.

### Suivi de livraison (à compléter à la fin de la revue)

- Source finale relue : non encore déterminée.
- Décision de refonte : à la fin de A01, selon observations.
- Commit web / tests / staging / approbation formateur : non réalisés.
- Observations de recette et durées : à relever ; preuves datées dans [RECETTE_LOG](../governance/RECETTE_LOG.md).

Les sections A02–A08 seront ajoutées au moment de leur revue, sans anticiper leurs défauts. La prochaine action reste définie dans HANDOFF ; le dossier conserve les notes, pas un second ordre de reprise.
