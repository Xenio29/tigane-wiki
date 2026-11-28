---
title: "Checkpoints et sauts Hyperdrive"
tags:
  - game-design
  - checkpoints
  - hyperdrive
---

# Checkpoints et sauts Hyperdrive

## Checkpoints séquentiels

Un circuit est jalonné de **checkpoints** à franchir **dans l'ordre**. Chaque passage valide le suivant ; sauter un checkpoint n'est pas comptabilisé.

```mermaid
flowchart LR
    S[Départ] --> C1[Checkpoint 1] --> C2[Checkpoint 2] --> C3[Checkpoint N] --> F[Arrivée]
```

## Hyperdrive Jumps

Les **Hyperdrive Jumps** sont des sauts hyperespace à haute vitesse : le vaisseau est propulsé sur un tronçon de parcours à très grande vitesse. Ils exigent de maîtriser :

- la gestion de l'énergie ([[03-Physique-de-Vol/Energie-et-Regeneration]]) ;
- l'Afterburner ([[03-Physique-de-Vol/Poussee-et-Afterburner]]) ;
- l'alignement du nez et de la vitesse ([[03-Physique-de-Vol/Aerofreins-et-Alignement]]).

À très haute vitesse, la caméra élargit son champ de vision ([[05-Camera-et-Optique/FOV-et-Distorsion-URP]]) et le mur du son est franchi ([[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]]).

Retour : [[01-Game-Design/index|Game Design]]
