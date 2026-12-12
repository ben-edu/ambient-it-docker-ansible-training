# HANDOFF — état au 2026-12-12

- Référence programme : annexe Ambient IT du 11/11/2026, 3 jours / 21 h, synthèse dans [CATALOGUE](docs/requirements/CATALOGUE.md). Le formateur a confirmé que cette synthèse est la base de travail et qu'il n'est pas nécessaire de renvoyer le PDF pour commencer. Original non relu dans cette conversation.
- Les règles pédagogiques, dont les précisions du 12/12/2026 (français intégral, script oral détaillé, explication des commandes, maîtrise du temps et examen critique), sont dans [PROJECT_RULES.md](PROJECT_RULES.md).
- Le formateur a accepté le principe d'une introduction « Pourquoi Docker ? Du problème à la solution ». Première version de la section 01 proposée dans la conversation de conception, non encore approuvée ni archivée comme support définitif. Durée cible proposée : 40 min. Progression : problème des dépendances, installation directe et VM, limites, conteneurisation, rôle de Docker, démonstration web Nginx sur VM formateur, synthèse.
- L'installation de Docker sur les VM des participants est envisagée comme section distincte, après l'introduction ; méthode, versions, caractéristiques des VM et accès à vérifier. Aucun TP exécuté, aucune preuve de réussite, aucun dimensionnement ni réservation d'infrastructure validés.

## Retour du formateur — révision de la section 01
- Refaire l'ouverture sous forme de récit court et accrocheur ; ne pas exposer les décisions de conception aux participants. Le texte de « Le problème initial » est apprécié et doit rester essentiellement inchangé.
- Revoir les visuels de l'installation directe, des VM, de la conteneurisation et de la comparaison VM/conteneurs ; pour les limites des solutions classiques, envisager une animation avant/après mettant en évidence les compromis face aux besoins, en conservant les explications.
- Introduire les questions sur namespaces et cgroups par le suspense pédagogique ; différer les réponses vers des manipulations Linux simples, utiles aussi pour apprécier le niveau des participants. Prévoir un visuel et les réponses de secours dans les notes du formateur.
- Réécrire « Pourquoi Docker ? » en continuité avec ces manipulations. Introduire l'image en posant la question de la création d'un conteneur, puis basculer vers l'installation de Docker et l'apprentissage pratique. Ne pas exécuter ni retravailler pour l'instant l'ancienne démonstration Nginx (1.6). La durée et l'ancien découpage sont à réévaluer, pas validés.

## NEXT
- Ouverture narrative facultative ; sous-section 1.1 validée. Solution A (installation directe) validée par le passage à la suite après révision du visuel ; privilégier des visuels épurés, sans logo Ambient IT.
- Solution B « Les machines virtuelles » présentée à la relecture : texte initial conservé, visuel à trois VM (Ubuntu, Debian, Rocky Linux), chacune avec ses applications, dépendances et noyau invité, sur un hyperviseur et un serveur physique communs.
- Après accord du formateur, passer uniquement à 1.3 « Les limites des solutions classiques », avec animation avant/après envisagée et texte conservé.
- Aucun support définitif de la section 01 archivé, aucun lab exécuté.
