# Roadmap — Docker & Ansible
15/12/2026. [Version intégrale antérieure (preuves, livraisons, budgets et décisions historiques, non prescriptive)](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/35f5dd9626de3eb9d56d6979d1e99f9e08fcf5b2/ROADMAP.md). Les anciens points de reprise, inventaires de livrables et preuves exactes restent consultables dans cette version et les fiches ; ne pas les réintroduire comme directives. Autorité : [PROJECT_RULES.md](PROJECT_RULES.md).

## État actif
| Jalon | État vérifié |
|---|---|
| Docker 1–8 / matière et projet communs | Approuvés staging dev febf9d09, Jenkins #385 ; modèle central 13 vues ; TP à froid ouverts |
| Introduction IaC | V3 approuvée, staging dev 772257eb, Jenkins #386 |
| Modèle central Ansible | V2 approuvée, dev 1ae19c57 #388 ; 3 vues/13 phases ; favicon et Justify corrigés #392, retour formateur positif |
| Ansible 01 | Architecture et installation, approuvée, dev 6b86abb6 #392 |
| Ansible 02 | Inventaires, SSH et ciblage, dev 7a6dfa59 #393, trois Actions success ; suite demandée |
| Ansible 03 | Ad hoc, modules et facts, dev 17efe7da #394, trois Actions success ; suite demandée |
| Ansible 04 | Playbooks, tâches et idempotence, dev 0ad6f957 #395, trois Actions success ; relecture distincte non confirmée |
| Ansible 05–08 | À concevoir, dans l'ordre et sur instruction |
| Revue intermédiaire catalogue | Après Ansible, avant recette complète |
| Recette réelle complète | Ouverte ; preuves partielles conservées |
| Script oral privé | Après recette/correctifs, contrat consolidé ; pas encore rédigé dans la nouvelle architecture |
| Terraform / intégration | Existant préservé ; refonte ultérieure distincte |
| Revue globale IaC | Après Terraform et intégration |
| Promotion SORIA main | Gelée, audit strict et autorisation explicite |

SORIA dev vérifié : 0ad6f957f5d33bc0a868e87b0a1e5e2bde24fb6b, Jenkins #395 et Actions 49526893872/49526893157/49526893296 success. Main SORIA inchangé : 8488dd703dad1b1055c9ea0fb24c3a8fa00008a9. Preuve publication via pipeline du SHA exact, pas une recette réelle des TP.

15/12/2026 — le formateur demande la clarification de la progression en classe et du TP final, puis la leçon 04. Leçon 03 : SORIA dev 17efe7da, Jenkins #394 et Actions 49525766125/49525766174/49525766236 success. Leçon 04 « Playbooks, tâches et idempotence » intégrée SORIA dev 0ad6f957f5d33bc0a868e87b0a1e5e2bde24fb6b, route /cours/infrastructure-as-code/ansible-playbooks-taches-idempotence/, lessonId ansible/04-playbooks-taches-idempotence, ordre 701.8, draft:true, hors sitemap et production, durée indicative 80 min. Playbook demo.yml file sur /tmp/soria-ansible-demo, syntax-check/list-hosts/list-tasks/check/diff/rejeu/stat ; dérive de mode contrôlée sur web1 ; haproxy.cfg et haproxy-lab.yml : mécanismes réutilisés de labs/mono-vm-probe/smoke.yml et haproxy.cfg, garde Ubuntu 24.04 sans systemd et hostname, plays lab/web/proxies, apt/copy/command/uri, sondes /proc et démarrage conditionnel, become distant, vérification des deux backends sur 28083, rejeu. Variantes Debian/Ubuntu systemd dédiées avec adresses backend réelles, module service et garde facts ; variante non exécutée. Ne pas modifier haproxy.cfg pendant le rejeu : le rechargement sur changement vient avec handlers. Les commandes avancées register/when/until sont fournies comme mécanisme du TP, approfondissement à la leçon 05. Un CTA cycle 5–6/rejeu, retour #apres-idempotence. Cinq fichiers SORIA modifiés seulement (nouvelle leçon, ajout ciblé wide, allowlist de retour, tests publication/navigateur), 13 blocs code décodés dont 3 playbooks, aucune modification CSS ni modèle approuvé ni autres leçons, main gelé. Le TP de recette historique ne valide pas cette leçon complète à froid. CI/Jenkins/staging confirmés sur ce SHA : Jenkins #395 success et Repository validation 49526893872, BTS production publication QA 49526893157, Browser QA 49526893296 success. Relecture visuelle formateur non distinctement confirmée. Le formateur demande d'abord la consolidation des règles (effectuée ici), puis décidera de la suite.

## Décision de consolidation du 15/12/2026
Le formateur ne veut pas diminuer le contenu pédagogique web pour tenir le programme Ambient IT. Le nouveau [contrat Script formateur](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md) impose une sélection au niveau des sous-sections : exigences catalogue, prérequis, rappels, sauts explicites motivés avec reprise, reports et options. Expliquer complètement chaque notion retenue, avec repères exacts, durée, gestes et preuves. Le contenu web demeure complet ; le temps est ajusté dans le conducteur après recette. Les huit leçons Ansible restent dans l'ordre ; les bases de 05/06 utiles à la progression ne sont pas supprimées. Les décisions antérieures incompatibles ont été retirées des référentiels actifs ; leurs preuves restent dans Git.

## Jalons à venir, dans l'ordre
1. Sur instruction, leçons 05 variables/conditions/boucles/handlers, 06 templates/rôles, 07 Vault et erreurs, 08 automatisation Docker (TP final) ; relecture et checks par leçon.
2. Contrôle intermédiaire de cohérence et de couverture du [catalogue](docs/requirements/CATALOGUE.md), y compris TP Docker, NFS, registre privé, réseau/Compose, introduction orchestration, Ansible/HAProxy, Vault/blocs, images/conteneurs et QCM.
3. Recette réelle complète à froid du parcours Docker/Ansible, mesures, incidents, correctifs et vérification des préparations ; ne pas confondre preuve historique et recette finale.
4. Après recette : finaliser sélection par sous-section, budget 1260 min, QCM et scripts privés, section par section. Cible 40/60 sur l'ensemble ; ne pas traiter le QCM comme une manipulation.
5. Terraform/intégration et clôture globale IaC sur instruction distincte ; pas un préalable à Ambient IT. Production séparée, audit du delta et accord obligatoire.

## Budgets et ressources
- Le planning indicatif J2 après-midi et J3 est dans [IAC_ROADMAP.md](docs/pedagogy/IAC_ROADMAP.md). Les anciennes estimations J1 (325–370 min hors marges, 360–425 avec marges, 365–435 avec variante registre distant) sont des repères historiques, non mesurés ; réestimer selon le web actuel et les tests. Les anciennes estimations de sections et conducteurs sont archivées dans la version antérieure. Ne pas imposer leur somme au planning actuel.
- Conserver les TP obligatoires et leur temps, sécurités et explications nécessaires. Recalculer théorie/pratique et marges après recette ; si incompatibilité persistante, soumettre arbitrage au formateur sans appauvrir le site.
- Lab : [MONO_VM_VALIDATION.md](docs/architecture/MONO_VM_VALIDATION.md) et [HANDOFF.md](HANDOFF.md) pour état réel. SSH/inventaires/facts/file/HAProxy et NFS partiellement validés sur VM de recette ; pipx à froid, registre privé, Vault/blocs et automatisation Docker via API restent à tester. Réutiliser CLI → Compose → modules community.docker, candidat port 28084 distinct de 28083, préserver les ressources existantes. Voir plan IaC.
- Matrice de liens modèles : [SUPPORT_PARTICIPANT.md](docs/pedagogy/SUPPORT_PARTICIPANT.md). Les anciennes fiches SECTION_01–07 et conducteurs historiques sont des sources, pas des livrables oraux actifs.

## Historique et sécurité de publication
L'audit initial du 14/12 avait trouvé cinq commits propres à main et divergence des arbres ; les SHA, inventaires exacts, anciennes PR, résultats et chemins de sources sont dans la version intégrale ci-dessus. Relever le delta frais avant toute promotion, ne pas réutiliser ces chiffres comme état actuel. Ne pas modifier SORIA, Jenkins, ni la VM au titre de cette consolidation documentaire. La reprise est dans HANDOFF.
