---
title: "Audio et DSP"
tags:
  - audio
  - dsp
  - index
---

# Audio et DSP

Script : `JetAudioController.cs`.

- [[06-Audio-et-DSP/Chaine-des-Etats-Audio|Chaîne des états audio]]
- [[06-Audio-et-DSP/Pitch-et-Filtrage-Procedural|Pitch et filtrage procédural]]

## Architecture

Le contrôleur gère **5 canaux `AudioSource` enfants** et un **`AudioLowPassFilter`**. Plusieurs couches partagent un même canal quand elles ne se superposent jamais (ex. allumage puis boucle).

```mermaid
flowchart TD
    J[JetAudioController] --> E[AudioSource Moteur]
    J --> R[AudioSource Crépitement]
    J --> A[AudioSource Afterburner]
    J --> W[AudioSource Vent]
    J --> B[AudioSource Bang supersonique]
    E --> L[AudioLowPassFilter]
```

Retour : [[index|Accueil du projet]]
