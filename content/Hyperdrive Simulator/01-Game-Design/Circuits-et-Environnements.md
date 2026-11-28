---
title: "Circuits et environnements"
tags:
  - game-design
  - circuits
  - environnements
---

# Circuits et environnements

Le jeu propose **cinq environnements** inspirés de lieux et d'ambiances du monde entier.

| # | Circuit | Ambiance |
|---|---|---|
| 1 | **New-York Bay** | Baie urbaine, gratte-ciels, vol rasant au-dessus de l'eau |
| 2 | **Sahara Air** | Dunes, chaleur, grands espaces dégagés |
| 3 | **China Sky** | Ciel de montagnes et de pagodes, brume |
| 4 | **Paris Rain** | Ville sous la pluie, reflets, visibilité réduite |
| 5 | **Venise Travel** | Canaux et lagune, passages étroits |

## Lien avec le rendu

Chaque circuit exploite l'**URP** : éclairage, brouillard et post-processing (voir [[05-Camera-et-Optique/FOV-et-Distorsion-URP]]). La densité atmosphérique influe sur la lisibilité des effets de vortex et du cône de Mach ([[04-VFX-et-Rendu-URP/index|VFX]]).

## Lien avec la bande-son

Chaque lieu est associé à un style musical ; voir [[01-Game-Design/Soundtrack]].

## Parcours

Un circuit est une suite de **checkpoints** séquentiels et de **sauts Hyperdrive** : [[01-Game-Design/Checkpoints-et-Hyperdrive]].

Retour : [[01-Game-Design/index|Game Design]]
