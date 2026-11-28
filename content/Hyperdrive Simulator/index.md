---
title: "Hyperdrive Simulator"
tags:
  - hyperdrive
  - unity
  - accueil
---

# Hyperdrive Simulator

*Hyperdrive Simulator* est un simulateur de course aérienne supersonique développé sous **Unity (Universal Render Pipeline)** en **C#** par **Tigane & Lenny**. Le joueur pilote le **Bobinator**, un chasseur à double tuyère à fusion nucléaire capable de franchir **Mach 1**, à travers cinq circuits internationaux.

Cette documentation relie chaque mécanique de jeu à la **physique** qui l'inspire et au **code C#** qui l'implémente.

## Sommaire

1. [[01-Game-Design/index|Game Design]] : univers, vaisseau, circuits, checkpoints, bande-son.
2. [[02-Controles-et-Inputs/index|Contrôles et Inputs]] : bindings clavier, manette, joystick.
3. [[03-Physique-de-Vol/index|Physique de vol]] : Newton, portance, poussée, énergie, aérofreins.
4. [[04-VFX-et-Rendu-URP/index|VFX et rendu URP]] : tuyères, vortex, mur du son.
5. [[05-Camera-et-Optique/index|Caméra et optique]] : FOV, distorsion, secousses.
6. [[06-Audio-et-DSP/index|Audio et DSP]] : 7 couches sonores réactives.
7. [[07-UI-et-HUD/index|UI et HUD]] : jauges et indicateurs.
8. [[08-Architecture-Code/Diagramme-des-Dependances|Architecture du code]] : dépendances entre modules.

## Vue d'ensemble

```mermaid
flowchart LR
    I[Inputs] --> P[PlaneController]
    P --> F[Physique de vol]
    P --> V[VFX]
    P --> A[Audio]
    P --> C[Caméra]
    P --> H[HUD]
```

Retour à l'accueil global : [[../index|Tigane.dev]]
