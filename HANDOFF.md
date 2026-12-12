# HANDOFF — état au 2026-12-12

- Référentiel : [CATALOGUE](docs/requirements/CATALOGUE.md), annexe Ambient IT du 11/11/2026, 21 h / 3 jours. Synthèse approuvée comme base de travail ; original non relu dans cette conversation.
- [Section 01](docs/pedagogy/SECTION_01.md) clôturée par décision explicite du formateur. Le formateur reprend les dernières parties depuis la première proposition. Déroulé et décisions archivés ; scripts complets et fichiers graphiques non consolidés dans le dépôt. Aucun TP Linux autonome, pas d'ancienne démonstration 1.6 avant installation.
- [PROJECT_RULES.md](PROJECT_RULES.md) : français oral détaillé, micro-unités, schémas techniques épurés du style initial, pas de motion design, séparation PREP/CLASS.
- [SUPPORT_PARTICIPANT.md](docs/pedagogy/SUPPORT_PARTICIPANT.md) : structure évolutive, futur lien Linux à renseigner après publication.
- Section 02 autorisée : installation et préparation de Docker sous Ubuntu. Première unité en revue : choix proposé de Docker Engine natif avec dépôt APT officiel, vérifications de version Ubuntu, architecture et présence éventuelle du client Docker. Vérifier les droits sudo, Internet et paquets conflictuels en PREP ; aucun changement de VM dans cette unité.
- Documentation officielle consultée le 12/12/2026 : https://docs.docker.com/engine/install/ubuntu/ et https://docs.docker.com/desktop/setup/install/linux/ . Version Docker annoncée dans le catalogue non confirmée pour les VM ; choisir et tester la version réelle avant installation définitive. Aucun TP exécuté, aucun dimensionnement validé.

## NEXT
Attendre validation de l'unité 2.1 (choix et vérifications). Puis concevoir une seule unité : préparation du dépôt APT officiel (prérequis, clé, source, contrôles), en expliquant les commandes et fichiers. Ne pas anticiper l'installation des paquets et le premier conteneur. Tester sur une VM de lab isolée et consigner les preuves avant validation technique.
