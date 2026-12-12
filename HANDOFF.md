# HANDOFF — état au 2026-12-12

- Référentiel : [CATALOGUE](docs/requirements/CATALOGUE.md), annexe Ambient IT du 11/11/2026, 21 h / 3 jours. Synthèse approuvée comme base de travail ; original non relu dans cette conversation.
- [Section 01](docs/pedagogy/SECTION_01.md) clôturée par décision explicite du formateur. Le formateur reprend les dernières parties depuis la première proposition. Déroulé et décisions archivés ; scripts complets et fichiers graphiques non consolidés dans le dépôt. Aucun TP Linux autonome ; ancienne démonstration Nginx 1.6 transférée explicitement dans la section 02 après installation, non supprimée.
- [PROJECT_RULES.md](PROJECT_RULES.md) : français oral détaillé, micro-unités, schémas techniques épurés du style initial, pas de motion design, séparation PREP/CLASS.
- [SUPPORT_PARTICIPANT.md](docs/pedagogy/SUPPORT_PARTICIPANT.md) : structure évolutive, futur lien Linux à renseigner après publication.
- Section 02 autorisée : installation et préparation de Docker sous Ubuntu. Première unité proposée : choix proposé de Docker Engine natif avec dépôt APT officiel, vérifications de version Ubuntu, architecture et présence éventuelle du client Docker. Vérifier les droits sudo, Internet et paquets conflictuels en PREP ; aucun changement de VM dans cette unité.
- Documentation officielle consultée le 12/12/2026 : https://docs.docker.com/engine/install/ubuntu/ et https://docs.docker.com/desktop/setup/install/linux/ . Version Docker annoncée dans le catalogue non confirmée pour les VM ; choisir et tester la version réelle avant installation définitive. Aucun TP exécuté, aucun dimensionnement validé.


- Stratégie validée : section 01 condensée à l'oral (20–25 min cible), explications pendant les manipulations, installation Docker sur VM initialement sans Docker, puis Nginx et architecture interactive. Application web participant via Google AI Studio Build à prototyper ; support oral formateur séparé. Voir [SECTION_02](docs/pedagogy/SECTION_02.md) et [SUPPORT_PARTICIPANT](docs/pedagogy/SUPPORT_PARTICIPANT.md).

- Organisation retenue : support formateur HTML distinct ; support participant autonome PDF ou HTML avec liens contextuels vers l'application intégrée au site du formateur. URL non encore définie. La section 01 fait l'objet d'une consolidation HTML locale sur demande ; ne pas annoncer un archivage du fichier dans GitHub sans preuve.

- Nouvelle organisation validée le 12/12/2026 : neuf simulateurs indépendants prévisionnels dans la collection Simulateurs de SORIA Académie, développés dans le projet du site avec infrastructure graphique commune. Voir [SUPPORT_PARTICIPANT.md](docs/pedagogy/SUPPORT_PARTICIPANT.md) pour le découpage. Le support participant PDF reste un livrable distinct à concevoir plus tard, avec liens vers les simulateurs publiés. Le modèle 01 couvre la section 02 ; l'introduction (section 01) reste distincte et clôturée. Ne pas confondre numéros de modèles et de sections.

- Le modèle Docker 01 v2 a été corrigé dans ce projet et approuvé par le formateur. Livrables locaux SORIA_Docker_Modele_01_v2.html et SORIA_Docker_Modele_01_v2_Sources.zip ; trois contextes, cinq phases APT, 13 opérations C, vues essentielle et approfondie. Validation de simulation distincte des tests Docker réels. Publication sur SORIA Académie non confirmée.
- Support formateur section 02 livré localement sous Docker_Ansible_Section_02_Formateur.html : 22 écrans, captures du modèle réel, scripts autonomes, commandes copiables, notes, vérifications et diagnostic. Navigation et projection vérifiées dans Chromium ; parcours estimé 49–54 min hors incidents, non mesuré. Les résultats Docker restent attendus. Aucun fichier HTML formateur publié dans le dépôt public.

## NEXT
Attendre la relecture du support formateur de la section 02 et les retours du formateur. Tester la séquence réelle d'installation et Nginx sur VM de lab isolée, consigner les preuves, confirmer les versions et la recette du site. Renseigner l'URL publique du modèle 01 après publication vérifiée. Le modèle 02 et le support participant PDF ne sont pas à anticiper sans instruction.
