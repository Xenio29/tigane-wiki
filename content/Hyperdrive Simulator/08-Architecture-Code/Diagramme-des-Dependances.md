---
title: "Diagramme des dépendances"
tags:
  - architecture
  - code
  - dependances
---

# Diagramme des dépendances

`PlaneController.cs` est le **cœur** du projet : il détient l'état physique (vitesse, énergie, entrées) et les autres modules le **lisent** pour produire effets, son, caméra et interface.

```mermaid
flowchart TD
    IN[InputSystem] --> PC[PlaneController.cs]
    PC --> AP[AfterburnerPlume]
    PC --> WV[WingtipVortexRibbon]
    PC --> SB[SonicBoomEffect]
    PC --> JA[JetAudioController]
    PC --> CAM[PlaneCamera]
    PC --> HUD[HUD]
    SB -->|PlaySonicBoom| JA
    SB -->|TriggerSonicBoomShake| CAM
```

## Rôle de chaque module

| Module | Lit depuis `PlaneController` | Documentation |
|---|---|---|
| `AfterburnerPlume` | throttle, afterburner | [[04-VFX-et-Rendu-URP/Tuyeres-et-Diamants-de-Choc]] |
| `WingtipVortexRibbon` | vitesse, dérapage, facteur G | [[04-VFX-et-Rendu-URP/Rubans-de-Vortex]] |
| `SonicBoomEffect` | `speedRatio` | [[04-VFX-et-Rendu-URP/Mur-du-Son-Mach-1]] |
| `JetAudioController` | throttle, afterburner, vitesse | [[06-Audio-et-DSP/Chaine-des-Etats-Audio]] |
| `PlaneCamera` | vitesse, afterburner, Mach | [[05-Camera-et-Optique/FOV-et-Distorsion-URP]] |
| HUD | énergie, throttle, états | [[07-UI-et-HUD/Jauges-et-Indicateurs]] |

## Principes de conception

- **Source unique de vérité** : l'état de vol vit dans `PlaneController` uniquement.
- **Dépendance à sens unique** : les modules d'effets lisent le contrôleur ; le contrôleur ne dépend pas d'eux.
- **Pas d'allocation par frame** : `MaterialPropertyBlock`, `Shader.PropertyToID` en cache.
- **Cohérence physique** : tout est cadencé sur `FixedUpdate()`.

Retour : [[index|Accueil du projet]]
