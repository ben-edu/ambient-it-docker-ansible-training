# VM Support — politique active d'assistance formateur

Décision approuvée le 15/12/2026. Autorité : [PROJECT_RULES](../../PROJECT_RULES.md). Reprise : [HANDOFF](../../HANDOFF.md). État des outils et preuves actualisés dans le [kit](../../labs/vm-support/README.md).

## Périmètre
Outils exclusivement destinés au formateur, pour préparer son environnement et intervenir ponctuellement si un incident perturbe la classe. Les participants ne lancent pas ces scripts ; ils exécutent les TP du cours web. PREP (préparation privée), SUPPORT (assistance ponctuelle), CLASS (manipulations pédagogiques), RECETTE (le formateur exécute les TP comme un apprenant) sont distincts. Un exercice restauré ne prouve pas sa réussite manuelle.

**PED-027 — préparation des cibles du TP Ansible :** tester d'abord la préparation manuelle sur la VM de recette, puis écrire et tester un outil PREP CP07 et CHECK/récupération ciblée au besoin pour le formateur, à reprendre sur instruction distincte après la priorité pédagogique actuelle (PED-028). Fournir trois cibles SSH/Python, sans HAProxy/Nginx, et un répertoire de travail dédié avant le TP ; les participants identifient ces cibles et réalisent eux-mêmes les apprentissages inventaire/SSH/Ansible. Préparer une fois Docker disponible et avant le bloc Ansible (organisation proposée), sans modifier CP00 ni cloner secrets, clés clients ou hôtes. Générer les identités par VM, contrôler les ports loopback, objets de lab, permissions du compte et confiance SSH, refuser collisions ou restauration destructive non confirmée. Outils réservés au formateur ; autres outils du kit/conducteurs restent différés selon PED-022.

Une copie versionnée du kit pourra rester sur chaque VM, dans un dossier dédié, par exemple /opt/soria/vm-support (emplacement à confirmer après diagnostic), non modifiable par un compte ordinaire. Le formateur l'utilise par SSH ou console si nécessaire ; aucun lancement automatique, aucune surveillance permanente. Dépôt public : usage réservé ne signifie pas confidentialité du code. Aucun secret, clé privée, inventaire réel des participants ni journal nominatif dans Git. Aucun lien pédagogique vers les scripts.

## Arborescence approuvée
```text
labs/vm-support/
  README.md
  lib/
  diagnostics/
  prepare/
  checkpoints/
  recovery/
  validation/
  clone/
```
| Dossier | Fonction |
|---|---|
| lib | Fonctions communes, vérification, journal, plan |
| diagnostics | Lecture seule : OS, ressources, paquets, services, ports, Docker/Ansible si présents |
| prepare | Préparation technique du profil initial |
| checkpoints | États attendus, dépendances, objets et fichiers |
| recovery | Réparations et restaurations ciblées |
| validation | Tests des outils, critères d'acceptation |
| clone | Checklist CP00, préparation et validation des clones |

Le [README](../../labs/vm-support/README.md) matérialise la racine ; les sous-dossiers sont créés avec leurs premiers fichiers utiles pendant la recette. Premier outil candidat CHECK : [check-cp00.sh](../../labs/vm-support/diagnostics/check-cp00.sh), première source épinglée eef97bf4b1f20daa1aeaac337bcc6b13b9db7092, relecture Git effectuée, syntaxe et exécution nominales rapportées sur les deux VM le 15/12/2026 ; candidat renforcé et tests hors VM du 17/12 détaillés dans le kit. Pas de PASS automatique. Ne pas modifier labs/mono-vm-probe.

## Checkpoints
| ID | État attendu |
|---|---|
| CP00 | Ubuntu GUI prêt, outils de base et kit support seulement ; Docker/Compose et Ansible non installés, aucune image ni cible de lab préchargée |
| CP01 | Docker Engine installé et fonctionnel ; [fiche D01–D03](../../labs/vm-support/checkpoints/CP01.md) |
| CP02 | Images et registre privé |
| CP03 | Volumes, bind mounts et NFS |
| CP04 | Réseaux et HAProxy |
| CP05 | Docker Compose |
| CP06 | Ansible Core installé et vérifié |
| CP07 | PREP : trois cibles SSH/Python fournies avant TP (PED-027) ; CLASS : inventaires et ciblage/SSH vérifiés |
| CP08 | Playbooks HAProxy/Nginx convergés |
| CP09 | Variables, conditions, boucles, handlers, templates et rôles |
| CP10 | Vault fictif et gestion des erreurs |
| CP11 | Automatisation Docker, HTTP, rejeu, récupération et nettoyage ciblé |

Pour chaque checkpoint, préciser lors de la recette : version du cours, prérequis, fichiers/objets exacts, état attendu, critères de réussite, dépendances, récupération et limites. Ces états ne sont pas des snapshots hyperviseur déjà disponibles. Ne pas supposer que tous les labs restent actifs ; respecter leur continuité et leur nettoyage. CP00 seul est l'état initial de clonage.

## Interventions
CHECK : lecture seule par défaut, rapport d'écarts. REPAIR : corriger le défaut identifié, préserver les travaux valides. RESTORE : remettre une portion du lab à un état connu, présenter le périmètre et les pertes éventuelles avant confirmation ; sauvegarder les éléments utiles. Retour complet : préférer snapshot/base saine avec Pascal plutôt qu'une purge globale.

Commandes courtes, vérification de cible/propriété des objets, plan avant restauration, confirmation des changements destructifs, journal local sans secrets, contrôles après action, codes de retour utiles, idempotence quand pertinente. Une VM sélectionnée à la fois par défaut ; aucune opération en masse implicite. Préserver CloudShop, autres labs, données apprenants, Guacamole et SSH. Aucun changement arbitraire de droits, réseau ou service d'accès. Les diagnostics CP00 ne dépendent pas de Docker/Ansible. Développer selon les incidents réels, tester chemins nominal, erreur et rejeu ; ne pas déclarer un outil validé sur contrôle statique seul. Si récupération sûre impossible, le signaler.

## Pascal — coordination simple
Demander uniquement l'accès SSH direct aux VM de la session indépendamment de Guacamole, les informations de connexion et droits nécessaires au dépannage selon sa méthode habituelle, ainsi que la méthode de snapshot/restauration et clonage. Ne pas imposer VPN, bastion ou nouvelles formalités si non nécessaires. Participants : Guacamole normal. Accès réels hors dépôt ; aucun changement d'infrastructure sans accord du responsable.

## Recette et base de clonage

A = recette principale ; B = réserve/support et essais ciblés autorisés, préserver CloudShop, NFS, cibles SSH et autres ressources historiques. Identifiants/adresses hors dépôt. CP00 initial de A préparé localement sans attendre Pascal ; résultat rapporté, preuve exhaustive non fournie. L'autorisation ponctuelle de remise à zéro de A sans archivage a été consommée et n'autorise aucune nouvelle purge. Elle remplace la proposition initiale de conservation réversible pour cette seule opération. Voir [registre](../governance/DECISION_REGISTER.md) et [kit](../../labs/vm-support/README.md).

Pour toute nouvelle préparation/restauration : préflight identité/OS, conteneurs/volumes, dépendances runtime, éventuels services Kubernetes, stockage/montages et simulation APT si applicable. Préserver les données utiles ; obtenir accord distinct pour toute destruction. Pas de purge globale ni modification B/SSH/Guacamole/réseau/données personnelles. Le formateur réalise les TP dans l'ordre de classe, relève versions, durées et preuves ; assistant accompagne, corrige les cours sur autorisation et développe les outils selon besoins. V1 privée par leçon testée simultanément suivant [contrat oral](../pedagogy/SCRIPT_FORMATEUR_RULES.md). Tester le kit séparément.

Après réussite, sauvegarder les preuves et remettre la VM du formateur à CP00 pour permettre à Pascal de la cloner. L'ancienne interdiction vise l'état de recette actif/non nettoyé, non une VM revenue à CP00 et validée. Préférer snapshot initial sain si disponible. Conserver outils de base et kit support validé, pas installations/objets de TP. Contrôler absence de clés de lab, secrets Vault, caches d'authentification, historiques sensibles, .state, .venv et données personnelles. Ne jamais cloner la clé privée du formateur. Pascal applique sa méthode de régénération des identités machine, hostname/réseau et clés SSH hôtes ; ne pas effacer automatiquement ces identités sur une VM en service. Valider un clone : identité distincte, Guacamole, SSH autorisé, ressources, accès réseau, CP00 conforme et kit disponible. Possibilités réelles de snapshot/clone et accès à confirmer.

## Suivi et ordre
Reprise uniquement dans [HANDOFF](../../HANDOFF.md) ; jalons dans [ROADMAP](../../ROADMAP.md) ; critères CP dans [REVUE_INTERMEDIAIRE](../pedagogy/REVUE_INTERMEDIAIRE.md). Inventaire des outils, preuve et limites dans le [kit](../../labs/vm-support/README.md). Ne pas rejouer une recette rapportée réussie pour un simple diagnostic. Développer REPAIR/RESTORE lorsqu'un incident ou un besoin réel le justifie.

[Version antérieure complète](https://github.com/ben-edu/ambient-it-docker-ansible-training/blob/2dbf526ca1a9990e68d5244658438d4b9379c705/docs/architecture/VM_SUPPORT.md) : historique non prescriptif.
