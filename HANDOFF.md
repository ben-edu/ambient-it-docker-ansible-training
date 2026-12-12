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

## NEXT
Attendre que le formateur transmette le simulateur 01 (installation, architecture Docker et premier conteneur), produit dans son projet de développement du site. Examiner ses écrans, actions, commandes et code si disponible ; relever les écarts avec le catalogue et les limites techniques, puis construire le support formateur correspondant par micro-unités. Ne pas lancer maintenant le support formateur de la section 02 ni le PDF participant. Les liens définitifs restent à renseigner. Aucun simulateur ou lab réel validé à ce stade.
