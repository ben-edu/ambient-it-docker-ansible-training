# Contrat actif — conception du script oral formateur Docker & Ansible

Décision explicite du formateur, 15/12/2026. Applicable à toute la formation Ambient IT, Docker ET Ansible. Ce document est une règle de conception et une grille de sélection, pas un conducteur oral livré. Le conducteur final reste privé et ne sera rédigé qu'après conception complète, revue de couverture et recette réelle à froid. Références : [règles du projet](../../PROJECT_RULES.md), [catalogue](../requirements/CATALOGUE.md), [matrice des simulations](SUPPORT_PARTICIPANT.md), [plan IaC](IAC_ROADMAP.md).

## 1. Deux périmètres distincts

- Le contenu apprenant SORIA est autonome, complet, cohérent avec le parcours DevOps et réutilisable en dehors d'Ambient IT. Ne jamais le supprimer, l'appauvrir ni raccourcir artificiellement une leçon pour faire tenir les 21 h.
- Le script oral définit exactement ce qui est enseigné en présence, ce qui est résumé, ce qui est montré ou pratiqué, ce qui est reporté et ce qui n'est pas présenté. Le temps est géré par cette sélection, pas en réduisant la qualité des explications des notions retenues.
- Les objectifs et exercices exigés par l'annexe catalogue du 11/11/2026 sont non négociables. Ajouter le socle technique indispensable à leur compréhension et exécution, même s'il n'est pas nommé dans l'annexe. Les approfondissements utiles mais non nécessaires restent dans SORIA en autonomie.
- Ne pas déclarer une leçon entière obligatoire ou facultative sans analyser ses sous-sections. Une notion non explicitement exigée peut être indispensable au TP ; un approfondissement d'une leçon obligatoire peut être différé. Distinguer exigence documentaire et choix pédagogique.

## 2. Matrice de sélection à préparer pour le conducteur

Lors de la conception du cours, tracer les dépendances, les occurrences de simulation et les objectifs. Après recette réelle, établir et relire le mapping de toutes les sous-sections de toutes les leçons Docker/Ansible, y compris les détails repliables, exercices et diagnostics. Utiliser le SHA/URL exact de la version approuvée ; identifiant de leçon, titre exact de sous-section, ancre ou repère de scroll, et début/fin de la portion concernée. Aucune sous-section sans décision. Si une même section contient des éléments de statuts différents, découper la ligne au niveau de la notion ou manipulation.

| Statut | Sens | Consigne dans le script |
|---|---|---|
| OBLIGATOIRE — CATALOGUE | Objectif ou TP explicitement demandé | Enseigner avec explication complète et exacte, manipulation et preuve si requises |
| INDISPENSABLE — PRÉREQUIS | Nécessaire pour comprendre, exécuter, vérifier ou sécuriser un objectif obligatoire | Enseigner au niveau nécessaire, expliquer pourquoi et relier au TP suivant |
| SYNTHÈSE / RAPPEL | Acquisition préalable ou détail utile ne nécessitant pas un nouveau développement complet | Indiquer exactement les points à rappeler, sans supprimer une explication indispensable |
| COMPLÉMENT — SAUTER | Approfondissement autonome, variante hors profil encadré ou répétition non nécessaire | Écrire explicitement « NE PAS ENSEIGNER / PASSER », raison précise et destination suivante ; laisser disponible sur le site |
| REPORTER | Notion traitée à un moment ultérieur justifié | Préciser le lieu de reprise exact et le prérequis maintenu |
| OPTION — SI TEMPS | Complément clairement isolé après les objectifs obligatoires | Durée maximale, condition d'activation, chemin normal si on le saute ; ne pas anticiper si cela menace un TP ou le QCM |

Champs obligatoires par ligne : jour / créneau / leçon / sous-section / repère exact / statut / référence catalogue ou dépendance / objectif / action formateur et apprenant / preuve attendue / durée théorie, pratique et marge / raison du saut ou report / transition suivante. Vérifier la couverture dans les deux sens : chaque exigence est enseignée et évaluée, chaque séquence retenue a une justification. Le parcours doit rester exécutable sans les sections sautées. Les alternatives de portabilité restent complètes sur le site ; en classe, sélectionner le profil réellement fourni et expliquer les distinctions indispensables.

## 3. Contrat du script oral privé

Pour chaque séquence retenue, écrire en français naturel un discours prononçable, complet et précis : besoin concret, mécanisme, vocabulaire, enchaînement causal, interprétation des commandes et paramètres utiles, résultats attendus, limites, questions/réponses, erreurs et résolution. Pas seulement des titres, mots-clés ou résumé de page ; aucune ambiguïté technique laissée au formateur. Donner des repères APP (page exacte, scroll, clic), VM (où exécuter, commande, état préalable), VÉRIFIER (sortie réelle/critère, décision en cas d'échec), PREP (préparation privée, jamais projetée). Indiquer transitions et temps de parole, manipulation apprenant, observation, attente réelle, diagnostics et marge. Ne pas masquer une notion ou un prérequis pour gagner du temps.

Pour une séquence sautée, écrire par exemple : « PASSER — [titre et repère exact] : variante systemd destinée aux hôtes indépendants ; le profil encadré utilise les conteneurs SSH sans systemd. Ne pas ouvrir ce détail ; reprendre à [titre/ancre]. » Ce n'est pas un texte oral à prononcer nécessairement. Pour un report, préciser la destination et le moment. Ne pas inventer d'ancre : utiliser le repère réellement présent et vérifier la navigation.

Pour chaque visite de simulateur : lien exact, vue, phase de départ, composants et flux à commenter, clics et actions, point d'arrêt, temps et retour contextuel. Pas de présentation intégrale du modèle ni répétition des phases vues ; regrouper les notions proches en une seule visite. Les autres phases sont explicitement différées ou omises. Le simulateur n'est jamais une preuve d'exécution.

## 4. Gestion du temps et critères de clôture

- 21 h = 1260 min sur trois jours de 420 min de formation. Cible catalogue 40 % théorie (504 min) / 60 % pratique (756 min) sur l'ensemble, pas par leçon. Clarifier le traitement des marges, pauses et QCM dans le planning réel avec le centre ; ne pas les comptabiliser artificiellement comme pratique. Réserver le QCM final et les TP obligatoires.
- Avant la recette : budgets et sélection de haut niveau indicatifs ; après recette : mesurer et consigner durées, incidents et temps de manipulation réels. Recalculer par créneau, par jour et au total ; prévoir un chemin nominal et un chemin de rattrapage qui retire les options, pas les exigences, les sécurités ni les explications nécessaires. Si le budget reste impossible, signaler le conflit et demander un arbitrage au formateur, sans réduire le cours web.
- Le script doit couvrir Docker CLI, registre privé, stockage/NFS, réseaux/HAProxy, Compose et introduction orchestration, puis Ansible déclaratif, architecture/installation/inventaires, ad hoc/facts, playbooks et tâches/HAProxy, Vault et blocs d'erreurs, automatisation Docker (images et conteneurs), QCM. Les notions de variables, conditions, boucles, handlers, templates et rôles sont retenues à la profondeur nécessaire à la continuité du TP ; approfondissements à classer sous-section par sous-section. La leçon Docker 8, Terraform et intégration IaC ne sont pas imposés en totalité par cette formation.
- Validation formateur : concordance de la matrice avec les pages réellement publiées, couverture catalogue, dépendances, temps mesurés, explications complètes, repères et sauts vérifiés, sécurité et preuves TP. Produire section par section seulement après la recette réelle et ses correctifs. Les anciens conducteurs HTML restent des références historiques privées, non des instructions actuelles.
