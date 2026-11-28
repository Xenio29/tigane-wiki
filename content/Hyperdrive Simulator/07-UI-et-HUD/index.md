---
title: "UI et HUD"
tags:
  - ui
  - hud
  - index
---

# UI et HUD

L'interface est affichée en surimpression de la vue du pilote et utilise `UnityEngine.UI` et **TextMeshPro**.

- [[07-UI-et-HUD/Jauges-et-Indicateurs|Jauges et indicateurs]]

## Principe

Le HUD **lit** l'état de `PlaneController` sans jamais le modifier : c'est un module **observateur**. Voir [[08-Architecture-Code/Diagramme-des-Dependances]].

Retour : [[index|Accueil du projet]]
