---
title: "Contrôles et Inputs"
tags:
  - inputs
  - index
---

# Contrôles et Inputs

Le jeu repose sur le package **`UnityEngine.InputSystem`**. Les entrées sont gérées dans `PlaneController.cs` et fonctionnent avec trois familles de périphériques : **clavier**, **manette** et **joystick**.

- [[02-Controles-et-Inputs/Bindings-Universels|Bindings universels]]

## Cycle de vie des entrées

```mermaid
sequenceDiagram
    participant U as Unity
    participant P as PlaneController
    U->>P: Awake()
    P->>P: SetupDefaultBindingsIfEmpty()
    U->>P: OnEnable()
    P->>P: Activer les actions
    loop chaque frame
        U->>P: Update()
        P->>P: ReadValue / IsPressed
    end
    U->>P: OnDisable()
    P->>P: Désactiver les actions
```

Retour : [[index|Accueil du projet]]
