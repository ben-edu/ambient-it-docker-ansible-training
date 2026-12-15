# VM Support — outils du formateur

Structure approuvée le 15/12/2026. [Politique et checkpoints CP00–CP11](../../docs/architecture/VM_SUPPORT.md) · [Règles](../../PROJECT_RULES.md) · [Handoff](../../HANDOFF.md).

Usage exclusif du formateur, hors TP participants. Copie versionnée possible sur chaque VM, sans exécution automatique. Arborescence cible : lib/, diagnostics/, prepare/, checkpoints/, recovery/, validation/, clone/. Les premiers fichiers seront ajoutés pendant préparation/recette, d'après les besoins réels. Premier outil candidat : [diagnostics/check-cp00.sh](diagnostics/check-cp00.sh). Source vérifiée par relecture Git ; syntaxe et exécution nominale rapportées sur une VM Ambient IT le 15/12/2026. CP00 non conforme (Docker/images présents). Seconde VM et branches alternatives à tester. Voir HANDOFF. CHECK lecture seule, REPAIR ciblé, RESTORE planifié et confirmé. Base clonable : CP00 validé, pas l'état de recette actif. Ne jamais versionner secrets ou journaux privés.

## Premier diagnostic CP00
Télécharger le fichier depuis le commit épinglé eef97bf4b1f20daa1aeaac337bcc6b13b9db7092 ; exécuter `bash -n check-cp00.sh`, puis `bash check-cp00.sh` en utilisateur normal. Aucun lancement automatique. Si l'inventaire Docker est reporté faute de droits, une nouvelle exécution après authentification sudo habituelle peut être nécessaire. Ne pas lancer un moteur arrêté pour compléter un diagnostic. Rapport à examiner avant toute action, aucun PASS automatique. Les sondes HTTPS sont en lecture seule, sans authentification.
