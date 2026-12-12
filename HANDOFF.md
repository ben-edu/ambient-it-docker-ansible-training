# HANDOFF — état au 2026-12-12

- Référence programme : annexe Ambient IT du 11/11/2026, 3 jours / 21 h, synthèse dans [CATALOGUE](docs/requirements/CATALOGUE.md), confirmée par le formateur comme base de travail ; original non relu dans cette conversation.
- Règles pédagogiques et décisions successives : [PROJECT_RULES.md](PROJECT_RULES.md). Travail par petites unités, français oral simple mais script formateur détaillé, explication précise des commandes et maîtrise du temps.
- Ouverture narrative facultative ; 1.1 validée explicitement. Solutions A et B de 1.2 : passage à la suite demandé après révision des visuels. 1.3 et 1.4 (principe de la conteneurisation) présentées chacune en quatre images fixes séparées et scripts associés ; le formateur a demandé la suite. Plus de motion design automatique, pas de logo Ambient IT.
- Structure provisoire distincte du support participant créée dans [SUPPORT_PARTICIPANT.md](docs/pedagogy/SUPPORT_PARTICIPANT.md), à enrichir progressivement sans rédaction anticipée. Pratique au centre, visuels réutilisables et concepts synthétiques.
- Les questions sur l'isolation Linux sont différées vers des manipulations simples ; réponses techniques disponibles dans les notes du formateur. Première unité proposée : PID namespace avec ps -e, sudo unshare --pid --fork --mount-proc bash, ps -e, exit et vérification. Vérifier les droits sudo et le fonctionnement réel sur les VM de lab ; aucune exécution ni preuve observée. Le réseau et les cgroups seront traités séparément. Ne pas confondre isolation PID et frontière de sécurité complète.
- Réécrire « Pourquoi Docker ? » en continuité avec ces manipulations. Introduire l'image par la question de la création d'un conteneur, puis basculer vers l'installation de Docker détaillée. Ne pas reprendre pour l'instant l'ancienne démonstration Nginx (1.6).
- Aucun support définitif archivé, aucun TP exécuté, aucun dimensionnement ni réservation d'infrastructure validés. Durées proposées non mesurées ; versions et caractéristiques des VM à confirmer.

## NEXT
Attendre la relecture de 1.4 complément technique, unité A (PID namespaces). Après accord, traiter une seule unité suivante (isolation réseau, puis cgroups) ; prévoir un test réel sur VM isolée et consigner les preuves avant validation technique. Ne pas avancer en bloc.
