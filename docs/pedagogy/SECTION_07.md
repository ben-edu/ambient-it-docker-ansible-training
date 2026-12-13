# Section 07 — Architecture Ansible, installation et inventaires

Statut : modèle 06 v1 livré pour relecture le 13/12/2026 ; support formateur HTML non commencé, en attente d'instruction. Aucun TP Ansible réel exécuté.

## Modèle 06
Fichiers locaux SORIA_Ansible_Modele_06_v1.html et SORIA_Ansible_Modele_06_v1_Sources.zip. Architecture SVG interactive et inspecteur, sans terminal simulé, backend ni accès SSH. 23 phases réparties en quatre contextes :
- A (5) : besoin d'automatisation, contrôleur/cibles, état souhaité, module file, idempotence.
- B (5) : vérifier Python, installer pipx via APT puis ansible-core, vérifier CLI, préparation des cibles.
- C (6) : inventaire, groupes lab/proxies/web, variables, INI/YAML, analyse et ciblage avec --list-hosts, exclusion.
- D (7) : clés SSH, contrôle d'identité hôte, test SSH, transmission ping, Python distant, retours par hôte, diagnostic.

En classe : A1–A3 puis B/C/D, puis A4–A5 pour la démonstration réelle du module file. Les commandes ad hoc sont introduites par ping/file ; développement complet et facts restent dans la section 08. 

## Contrat de lab à valider
- Contrôleur Ubuntu et trois cibles Linux isolées (proxy, web1, web2), topologie proposée pour les futurs playbooks HAProxy, non dimensionnée. Adresses 192.0.2.11–13 et compte stagiaire purement illustratifs, à remplacer. SSH port 22 illustratif ; adapter ansible_port si besoin. PREP côté cibles : comptes autorisés, SSH, Python compatible, réseau isolé, empreintes hôtes vérifiables. CLASS : installation Ansible sur le contrôleur, inventaire et connexion.
- Installer ansible-core via pipx, sans sudo pipx ni pip système ; vérifier matrice Python et fixer version compatible avant formation. Collections supplémentaires à installer plus tard selon besoin. Aucun agent Ansible permanent sur les cibles Linux.
- Clé de lab dédiée ~/.ssh/ansible06_lab ; ne pas écraser une clé existante. Clé privée uniquement sur contrôleur. Vérifier empreinte hôte via canal fiable avant ssh-copy-id/connexion ; aucune désactivation du contrôle d'identité. Utiliser uniquement des comptes et machines autorisés ; sudo distant seulement selon besoin. 
- Les deux inventaires complets sont dans le ZIP ; utiliser YAML pour D et A4/A5 ou adapter explicitement -i. Hôtes proxy/web1/web2 distincts des groupes proxies/web/lab. Le choix de motif exclut les autres hôtes ; --list-hosts ne les contacte pas. Erreur de parsing illustrée par paramètre ; fichiers de référence valides.
- Démonstration file : répertoire /tmp/ansible06-demo dédié au lab et neuf ou conforme, vérifier avant création ; deuxième passage changed=false si aucun écart ; retrait rmdir seulement si vide. Ne pas généraliser l'idempotence à tous les modules.
- Scénarios d'erreur sur web2 : SSH inaccessible, clé refusée, identité hôte non vérifiée, Python absent/incompatible. Retours individuels des autres cibles sélectionnées ; pas de résultats réellement observés.
- Tests effectués : 71 assertions d'état/contenu/graphes, Chromium via set_content sur 23 phases (navigation, sélection nœuds à la souris/connexions au clavier, paramètres, erreurs, animation, zoom, mobile, aucune erreur JS relevée) ; analyse statique YAML PyYAML. Pas de test Ansible réel, pas de publication site ni recette vidéoprojecteur. Les états sont des instantanés pédagogiques indépendants.
- Versions, IP, droits, durée, ressources et preuves à relever en PREP. Support participant PDF non commencé, URL publique du modèle à renseigner après publication vérifiée.

## Références officielles
https://docs.ansible.com/projects/ansible/latest/installation_guide/intro_installation.html
https://docs.ansible.com/projects/ansible/latest/inventory_guide/intro_inventory.html
https://docs.ansible.com/projects/ansible/latest/inventory_guide/connection_details.html
https://docs.ansible.com/projects/ansible/latest/collections/ansible/builtin/file_module.html
https://docs.ansible.com/projects/ansible/latest/collections/ansible/builtin/ping_module.html
