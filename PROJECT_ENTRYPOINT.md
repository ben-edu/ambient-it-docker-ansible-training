# Point d'entrée obligatoire — Docker & Ansible

**À suivre avant chaque nouvelle tâche liée à ce projet (y compris correction, contrôle, validation, reprise dans le même onglet et dans un autre onglet), puis à sa clôture.** Le contexte de conversation et la mémoire ne remplacent jamais la lecture des sources actuelles.

## 1. Avant d'agir — ouvrir le référentiel
1. Ouvrir ce fichier sur la branche principale actuelle du dépôt technique ; relever le SHA de la tête. Lire [PROJECT_RULES.md](PROJECT_RULES.md), autorité normative, puis [HANDOFF.md](HANDOFF.md), seule reprise immédiate.
2. Lire [ROADMAP.md](ROADMAP.md) pour les jalons et [registre des décisions](docs/governance/DECISION_REGISTER.md) pour les décisions impliquées. Consulter seulement les autorités spécialisées nécessaires à la tâche, selon le tableau ci-dessous. Utiliser une même révision des documents lorsque possible.
3. Vérifier la dernière demande du formateur, le périmètre autorisé, les dépendances, les décisions récentes et les preuves existantes. En cas d'ambiguïté ou de conflit non résolu, demander un arbitrage **avant** une action contradictoire, destructive ou hors périmètre. Ne pas inventer d'état ou de règle. Si les sources ne peuvent pas être relues, signaler le blocage ; ne pas engager de nouvelle décision, conception, modification ni clôture comme si elles avaient été vérifiées.
4. Si la tâche implique SORIA, lire les autorités site project-control, contrôler les SHA de dev et main, les CI et les règles de publication ; appliquer PED-018/019 pour la réconciliation et l’atelier Build, sans force push ni publication non approuvée. Les analyses de documents et conducteurs privés ne constituent pas une modification SORIA.

| Nature de la tâche | Documents spécialisés à ouvrir |
|---|---|
| Cours, contenu/TP, couverture catalogue | [CATALOGUE](docs/requirements/CATALOGUE.md), [architecture pédagogique](docs/pedagogy/LEARNING_ARCHITECTURE_REDESIGN.md), [gabarit apprenant de référence](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [matrice support apprenant](docs/pedagogy/SUPPORT_PARTICIPANT.md), [revue R/T/CP](docs/pedagogy/REVUE_INTERMEDIAIRE.md), source exacte MDX/modèle concerné |
| Conducteur privé | Contrat [SCRIPT_FORMATEUR_RULES](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md), gabarit approuvé D02 V1 et source exacte de la leçon, ainsi que catalogue, matrice et revue ; lire le fichier privé lorsque accessible, ne pas prétendre l'avoir lu sinon |
| Ansible/IaC | [IAC_ROADMAP](docs/pedagogy/IAC_ROADMAP.md), [dossier évolutif de refonte Ansible](docs/pedagogy/ANSIBLE_REDESIGN_LOG.md), références du lot ci-dessus ; noter les retours à chaque petite séquence |
| VM, recette, aide, clonage | [VM_SUPPORT](docs/architecture/VM_SUPPORT.md), [kit](labs/vm-support/README.md), fiche CP et critères de la [revue](docs/pedagogy/REVUE_INTERMEDIAIRE.md) ; [journal de recette](docs/governance/RECETTE_LOG.md) ; journal [mono-VM](docs/architecture/MONO_VM_VALIDATION.md) seulement si preuve historique pertinente |
| Atelier de conception assistée / Google AI Studio / IA pédagogique | [AI_STUDIO_WORKSPACE](docs/pedagogy/AI_STUDIO_WORKSPACE.md), [gabarit](docs/pedagogy/GABARIT_SUPPORT_APPRENANT.md), [contrat oral](docs/pedagogy/SCRIPT_FORMATEUR_RULES.md), sources de la leçon et autorités Academy-local selon périmètre |
| Décision, organisation ou documentation | [PROJECT_RULES](PROJECT_RULES.md), registre des décisions, documents concernés et contrôle de cohérence ci-dessous |

Archives SECTION_01–07 et versions Git antérieures : preuves historiques non prescriptives, à ouvrir uniquement si nécessaire. Kubernetes et pilotage administratif séparés, non consultés par défaut.

## 2. Pendant — appliquer et enregistrer
- Respecter le catalogue et les limites de sécurité. Le formateur choisit le rythme ; aucune nouvelle leçon, recette, intervention VM, correction SORIA ou promotion anticipée sans autorisation.
- Si une politique ou une décision change, identifier précisément la précédente, le périmètre et les références affectées. Appliquer le mécanisme de gestion des décisions de [PROJECT_RULES](PROJECT_RULES.md#gestion-des-décisions-et-clôture-des-tâches), modifier les autorités actives ensemble et inscrire la trace au registre. Une hypothèse, un résultat de test ou une proposition n'est pas automatiquement une décision.
- Distinguer proposition, livraison, relecture, simulation, contrôle de source, preuve VM et validation. Aucune durée/réussite inventée.

## 3. À la clôture — transmettre et contrôler
Pour toute tâche qui modifie l'état, produit un livrable, reçoit une validation ou fixe une décision : mettre à jour le journal/fiches concernés, la ROADMAP si jalon affecté et **HANDOFF** (même si la reprise ne change pas, dater et indiquer le résultat de la tâche). Le HANDOFF ne contient qu'un état courant et une prochaine action ; ne pas y empiler les journaux. Réviser les matrices et autorités spécialisées touchées ; ne pas modifier inutilement les autres documents. Une réponse explicative pure, sans changement ni retour de preuve, ne nécessite pas un commit vide.

Contrôler le différentiel et les conflits de décisions, vérifier les liens et la structure avec `python3 tools/check_project_docs.py` depuis une copie du dépôt (ou sur une copie cohérente des sources). Pour tester le garde-fou lui-même après modification : `python3 tools/test_project_docs.py`. Contrôle structurel ≠ vérification sémantique : relire les changements, les statuts, les limites et la reprise. Vérifier la tête avant publication ; regrouper les écritures documentaires cohérentes dans un même commit et relire le résultat distant. Si une vérification/écriture est impossible, le signaler et distinguer travail réalisé de travail restant.

Dépôt technique public : aucun secret, accès, donnée participant, facture, contrat ni conducteur privé. Voir [PROJECT_RULES](PROJECT_RULES.md).
